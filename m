Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262579;
	b=pg5bYV6OBBSp/5KMoyPcAwtpRWred064YjUq0AgcogjYxBNT7HpxBCJ73pVLeOwHLJ16
	 FIGYYAMCF0E07B3vhWdfWY3M0BAf00K+mCSR56UBhZYhD4UlDNXsuduWEMvsZ4njjmj84
	 vbHxOyLGRwLWPWx0ab2vXMVU/zCFhOmR1vcilzJdyYznc9KgaNiC41qHifBir6GaPTDIZ
	 QXsWHr6cs5C9QNWcLp0vAuoUrM60xRHdHMKqmf8RKgNUYk9aEjwIJvun/ewEL2fT31BBQ
	 bTSxYh7fxh1zAofqYR4HDsO9vrrUUsKXM+7bxe6j4cD9gAUHcLEbQUwPmzyVsLKL1LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262579;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding;
	bh=tqlfzroL4xwb5VoAXpRn+DDLBaOatEKBcolVFbtxkNw=;
	b=OZ4URhPVdUCxSglyuy4wCsbPrjlytVKMjFguzRqRI5qL8kY6abp8SRbNoqgVV4Oq03ZM
	 k4flu9Xxu4HtvjxxcF2z5TWdXDLgk6a5vzCmBgkKrMwo4s5aI8bPKpovrkH3D7qb6vdWO
	 2MmVCL8wyfDnrv+P8wfpkqPSeylkA9f/FZNzHJzcvX/MT0o7W5j8VbqyIbfZ+6rB7Qe1c
	 bpajXfRbD7QpgV+O5hGf+3wbk0sD7e1nn7SUWUWOK8EZVNovEbh+7pAgcRX6rqhbXZhgm
	 GRTbjBbYgEAaEWNx2irEdWLTtXIYsZpWZPsz0rAn+D+StAm9UXc+PcTYBLfRc8+uFiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eNmasRLe;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92525606A329
	for <virtio-dev@lists.linux.dev>; Mon, 14 Dec 2026 15:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92525606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eNmasRLe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797262577;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tqlfzroL4xwb5VoAXpRn+DDLBaOatEKBcolVFbtxkNw=;
	b=eNmasRLeuQNe6IwnvlOy3Mssikm1IIM5u6pHswfvrkz8GPao+tMFUgOjcDmRtbz9w536gO
	HVQrOlHUKK/uFFnSGOy3QDUzjxrSk+5pHJqW1yvnCg/gkHpW75tdaYbEYJbtMVpZPjGzrd
	iQSuD8bgCZTSJUYV72L+eSEwInYoSOc=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-644-iFpOCaHpOdqLgAIGJ2z0gA-1; Mon,
 14 Dec 2026 15:36:12 +0000
X-MC-Unique: iFpOCaHpOdqLgAIGJ2z0gA-1
X-Mimecast-MFC-AGG-ID: iFpOCaHpOdqLgAIGJ2z0gA_1797262570
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8D005180049F;
	Mon, 14 Dec 2026 15:36:09 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 5DCB3180047A;
	Mon, 14 Dec 2026 15:36:08 +0000 (UTC)
Date: Mon, 14 Dec 2026 10:36:07 -0500
From: Stefan Hajnoczi <stefanha@redhat.com>
To: Joe Hattori <hattorij@google.com>
Cc: Keiichi Watanabe <keiichiw@google.com>, virtio-dev@lists.linux.dev,
	virtualization@lists.linux.dev, qemu-devel@nongnu.org,
	Jonathan Protzenko <protz@google.com>,
	Andrew Walbran <qwandor@google.com>,
	Dmitry Torokhov <dtor@google.com>, Will Deacon <will@kernel.org>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Cornelia Huck <cohuck@redhat.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	Jason Wang <jasowang@redhat.com>,
	Anatol Belski <anbelski@linux.microsoft.com>,
	Dylan Reid <dgreid@gmail.com>, Daniel Verkamp <drv@meta.com>,
	siddharth.priya@uwaterloo.ca
Subject: Re: [ANNOUNCE] lean-virtio: executable Lean 4 specification for
 VIRTIO 1.4
Message-ID: <20261214153607.GB904158@shajnocz.csb>
References: <20261209164510.4145983-1-keiichiw@google.com>
 <20261210203401.GA401640@shajnocz.csb>
 <CAFD4b0jy3KOe-OTaFTaVJbhH4Jo7iyJ-dDV-2wruEcb5023Ajg@mail.gmail.com>
X-Mailing-List: virtio-dev@lists.linux.dev
List-Id: <virtio-dev.lists.linux.dev>
List-Post: <mailto:virtio-dev@lists.linux.dev>
List-Help: <mailto:virtio-dev+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CAFD4b0jy3KOe-OTaFTaVJbhH4Jo7iyJ-dDV-2wruEcb5023Ajg@mail.gmail.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-MFC-PROC-ID: eD10Jz2s0vSFollAoZ_JV8rYfABBDiUBA10QjSwA5KI_1797262570
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Fri, Dec 11, 2026 at 03:26:48PM +0900, Joe Hattori wrote:
> On Fri, Dec 11, 2026 at 5:34 AM Stefan Hajnoczi <stefanha@redhat.com> wrote:
> >
> > On Wed, Dec 09, 2026 at 10:45:10AM -0600, Keiichi Watanabe wrote:
> > > Hi everyone,
> > >
> > > We are announcing lean-virtio [1], an open-source, executable Lean 4
> > > specification of OASIS VIRTIO 1.4 CS01. It currently covers
> > > Split/Packed virtqueues, Modern PCI/MMIO transports, and
> > > Console/Entropy devices, and we plan to expand coverage going forward.
> > > We also publish a side-by-side HTML viewer [2] mapping the OASIS text
> > > to Lean (no Lean installation required):
> > >
> > > Repo:   https://github.com/google/lean-virtio
> > > Viewer: https://google.github.io/lean-virtio/
> > >
> > > We see three main benefits to this approach:
> > >
> > > 1. Improving spec clarity and correctness through formalization
> > >    Formalizing the OASIS text in Lean surfaced 26 ambiguities,
> >
> > Does "surfaced" mean they became apparent to the author while writing
> > Lean or is there some formalization that detected the missing read
> > barrier?
> 
> It is a mix of both. Some items became clear while writing the Lean
> model, and others came from the formalization itself: failed proofs,
> counterexamples, or testing against the executable spec.
> 
> The missing read barrier is one of the latter. We modeled the
> virtqueue memory ordering under RC11 and tried to prove that the driver
> never reads a stale used ring entry or buffer. The proof only goes
> through with a driver barrier between reading used idx and reading the
> entry, and the spec does not require one. Without it, Lean gives a
> concrete execution where the driver sees the new used idx but reads the
> old buffer contents [1].
> 
> For reference, I sent a patch that adds the requirement [2].
> 
> [1] https://github.com/google/lean-virtio/blob/2436f70e7bc29f81b7d1dbba15a5162a71c9fdfe/LeanVirtio/Proofs/Virtqueue/Ordering/Split.lean#L259
> [2] https://lore.kernel.org/virtio-comment/20261211055004.115165-1-hattorij@google.com/

Nice, that's an interesting result for verification because it's easy to
miss memory ordering issues!

Stefan

