Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934852;
	b=KYJOH8Zmcs+gNMk2D4piFjOWTnqee8Q1I2L6f+A8H9VUzrQZelxbExkSsky8CYxArs6I
	 k73oLIya0nI6DhK2Fhy5UDpWqCXtnrkefvBJkWRNN/1nbcAA5gfp+CaRJszWo+JGuxhMK
	 8e+7/ulpOP4XlVzKtdTh2u9jYFOR3cNe6OaFSigqqCJLg5kx+nU639twN5FSYFoRuM6Ub
	 5cQpdIbs8lP0Wl8/kebDFOGWWLNgvdQVlE6FRaVwkI5Zn8j4Ql8KiF7vHervOJ311+I7A
	 2nGp55m4+Qlx7/groebfx7LgRUaafquk2WaGoZ8UuqUib6maUG0vfR8ZC7DG/iqiV6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934852;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding;
	bh=rc6++e/YJ5I86kkXN9dlm+c58WKi/0p57uMjwuIuIlw=;
	b=XZ/PCVHgnIwh9aS0CtgPkoQ3J4wgQhxd/VZWmg/OozI4JR78ojTfFMRxLHXvV3T6V9HB
	 S5hqZnV2d++naJssNm/0YdOBxOH6WDghDNe7wyJw9Npwj4vW8yPP5OOmEys6Idv8vs2Bx
	 iLYtpljQt6AbD107CcDOzs3REiv31rNPaM0XJt7MpApJnWoz/SD/O7A/DuEU42hqERxCT
	 E87dCy5ByheUGRVv5SBZWKDbxykBPh03QoaarPhTyqarZVJ+qZEDUFgBURG+pFFYU0dND
	 XwvRinIU3UOFTAwwukb/apIL0wNMBSsJEubfBsnmRe9c/hGC8Tj4OC2uBBiy/TwEIlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="goT8R/O2";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F94606A31A
	for <virtio-dev@lists.linux.dev>; Thu, 10 Dec 2026 20:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F94606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=goT8R/O2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796934851;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rc6++e/YJ5I86kkXN9dlm+c58WKi/0p57uMjwuIuIlw=;
	b=goT8R/O2pWkzD8Ctr8IVU7XZh7SKbrg3Lu7hZb0w9H9O/b7FbZdi18CANY3euSFbdlWiW6
	7pyhpNvUETxv0B4jO4VU4Cl5jankxy9gMc/dfMODjdIHns8pvg9btS3ECwhcbqf6n1ekCi
	HdJEXk17+6oKQ0GUPdxblSW8cBmSbE4=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-193-rB-Rx3l-MCusT-xf98uEHw-1; Thu,
 10 Dec 2026 20:34:06 +0000
X-MC-Unique: rB-Rx3l-MCusT-xf98uEHw-1
X-Mimecast-MFC-AGG-ID: rB-Rx3l-MCusT-xf98uEHw_1796934844
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1B6F3180047A;
	Thu, 10 Dec 2026 20:34:04 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id F29381956086;
	Thu, 10 Dec 2026 20:34:02 +0000 (UTC)
Date: Thu, 10 Dec 2026 15:34:01 -0500
From: Stefan Hajnoczi <stefanha@redhat.com>
To: Keiichi Watanabe <keiichiw@google.com>
Cc: virtio-dev@lists.linux.dev, virtualization@lists.linux.dev,
	qemu-devel@nongnu.org, Joe Hattori <hattorij@google.com>,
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
Message-ID: <20261210203401.GA401640@shajnocz.csb>
References: <20261209164510.4145983-1-keiichiw@google.com>
X-Mailing-List: virtio-dev@lists.linux.dev
List-Id: <virtio-dev.lists.linux.dev>
List-Post: <mailto:virtio-dev@lists.linux.dev>
List-Help: <mailto:virtio-dev+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261209164510.4145983-1-keiichiw@google.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: sgpSSrLV12LBlP0iFm1yfKFVpkCY7XDZ_hC5m1QeAgQ_1796934844
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Wed, Dec 09, 2026 at 10:45:10AM -0600, Keiichi Watanabe wrote:
> Hi everyone,
> 
> We are announcing lean-virtio [1], an open-source, executable Lean 4
> specification of OASIS VIRTIO 1.4 CS01. It currently covers
> Split/Packed virtqueues, Modern PCI/MMIO transports, and
> Console/Entropy devices, and we plan to expand coverage going forward.
> We also publish a side-by-side HTML viewer [2] mapping the OASIS text
> to Lean (no Lean installation required):
> 
> Repo:   https://github.com/google/lean-virtio
> Viewer: https://google.github.io/lean-virtio/
> 
> We see three main benefits to this approach:
> 
> 1. Improving spec clarity and correctness through formalization
>    Formalizing the OASIS text in Lean surfaced 26 ambiguities,

Does "surfaced" mean they became apparent to the author while writing
Lean or is there some formalization that detected the missing read
barrier?

>    omissions, and spec bugs [3] -- for example, a missing read barrier
>    in the Split used-ring consumer pseudocode (§2.7.8.3 / §2.7.14). We
>    are happy to discuss them here and also plan to upstream
>    clarification proposals to virtio-comment@. Proving theorems and
>    witnesses over the formalization further shows that, at the spec
>    level, the rules are mutually consistent once those issues are
>    resolved.
> 
> 2. Formal verification of implementations (WIP)
>    Using Aeneas [4] to translate Rust to Lean 4, we are verifying both
>    a guest driver (virtio-drivers [5]) and a VMM (crosvm [6]). Beyond
>    spec conformance, we aim to prove safety under adversarial peers:
>    e.g., that a VMM stays safe against a malicious guest (such as
>    panic-freedom and termination, depending on the VMM and verifier),
>    as well as driver safety under an untrusted host.
> 
> 3. Using the spec as an executable oracle
>    Because the Lean spec is executable, it compiles into a standalone
>    oracle for differential testing. The repo includes a lightweight C99
>    trace recorder and offline auditor (with a QEMU walkthrough [7], and
>    no Lean linkage in the VMM/device under test). While existing
>    fuzzing mostly targets crashes, this also catches subtler spec
>    violations. It complements frameworks like virtio-villain [8];
>    running its in-scope tests against lean-virtio helped cross-validate
>    both the spec and a few edge-case test assumptions.
> 
> We have also run preliminary tests against several open-source VMMs and
> guest drivers. We have started reporting the issues we found and will
> continue reporting the rest to each project as we go.
> 
> Feedback is very welcome!

Thanks for sharing this!

Stefan

> Best regards,
> Keiichi Watanabe and Joe Hattori
> 
> [1] https://github.com/google/lean-virtio
> [2] https://google.github.io/lean-virtio/
> [3] https://google.github.io/lean-virtio/?view=ambs
> [4] https://github.com/AeneasVerif/aeneas
> [5] https://github.com/rcore-os/virtio-drivers
> [6] https://github.com/google/crosvm
> [7] https://github.com/google/lean-virtio/blob/main/conformance/auditor/QEMU_GUIDE.md
> [8] https://github.com/weltling/virtio-villain
> 

