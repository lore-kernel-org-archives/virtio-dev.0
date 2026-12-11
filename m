Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796970424;
	b=Vyf52A2i3MCjob3/nDUQHyj8hVi0QNjbRy0xpb7SbcZmrD0crM6P16O0oS0DiNvGn1qk
	 zOb1OIZKXeP5MSBMSnFVl43GVsEJa92u6ooxH4417+uVqoO2HVs/NpNYw95CUULUfffhC
	 OVxY+E6akNPJqbANe/UHmG88qDsRhoizRYOUMP6ADEcS8i+5RdCCAPomywPmhXf91DEPf
	 NGo5MLyuVtWT9Oib6iIcA+GPnb5AQKlWNvlaF5gZCRD0LfZixuxK5wWWKUotxN7lzYJwx
	 1WEok8jZkWfigrutOIxHR/5ImLPM+NjkA/zufPqWpiMnx63vK/QM3jqi2f3y2x2zayg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=o6txRzjlLBNHnHycGdeLk3JEYvemJn3r8cCoo3ey4VA=;
	b=Ps18NgUSKhDSiGt3Iigb8zFHDMNkH7iDnT+fHnxLrSEnw6yJEZV5KEgfgZJkc1h1ELbu
	 YnSn5HgV6g77K46ikPMkLsFywYO0iQS96fJgCT1z4A0KIQTW1Wp9JDbgKlSlEMvuPCC7t
	 G3Wctnue/AlNGbBClfGrimZZLs70CEbgnSLW8O883uKrR/9SlktqlYUwamhLI3Z1ZCV+p
	 8iu301PxO1x6i17s0NFA8AVSyOZz91RxW1itRRxHr8H8SkHIRZRsuRS5wCUqpz0nbbUGZ
	 37IvXjgikJbAjTbF6sRuunmzbNWEZNqQYXSclX8hV27QZpJiukHfrJquzeeYX7/MdoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bTAo4AAZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8435606A682
	for <virtio-dev@lists.linux.dev>; Fri, 11 Dec 2026 06:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8435606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bTAo4AAZ
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so4547a12.1
        for <virtio-dev@lists.linux.dev>; Thu, 10 Dec 2026 22:27:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796970421; cv=none;
        d=google.com; s=arc-20260327;
        b=tB4HcslH+cZ9Lo/x2zQBdjse00i1RX8l2Qt3jVS8X+pIC+aFAA1WeHxyiaEFYJaM3e
         09kLpW+k0vYpijwHlH1g5buZIkCcPmaMB+75uVt7UHl80J01QPXfrDUxoTLij8dbjEXu
         /ZhSlPc7fr9B+zEcvJH386z3mVHwCUCno2ReRtj3lFoWWR5SM8GU6T//OCTaDDV0BlH3
         JxLcTLrPxf/ucO3vEd0WQXlAL8TJLCzbiLmZZG6NNfXOrC1lTgiIoKnCN7fmqHY7LSCJ
         ILCC+g0WM5R7AJPPZrn/urID2xrHUcPubL1tKXrrX4WeS48SWgTBWXMTDtLZRa1ctYc0
         W6Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o6txRzjlLBNHnHycGdeLk3JEYvemJn3r8cCoo3ey4VA=;
        fh=DE2vs5RY2Dkl17abWeTIqf418ppL/xrwC6YlPyBSchU=;
        b=XARvjMkZkaArcA2rOKp1xGGSX7kyjQsAE/MI9JrEKLPVlscQv2xdlgQcbZQq6AOH5H
         t/1GVQxk5E69LPiMVUq6MAEpjAIYLaMMheTYv3j4F+6UkdTTIpyP9S0RzL2D/DIPwxCf
         idkoaH4libkK2aSD3uNVDoUbdq+XYu+ABPy/AmWflnp9TWTGFOjq7U/JcyYcsPGrEVlg
         xOzqi58YrHdbVMNfejbmDvVx/T+YlICrTdg/5YqmPvnOb/KfPWEr7Wi1QpNfre9OO6Xb
         waCJatdq0MnGSqLU5aB5GOYXlfSkpuhfFmYr3EAQfzzHNh1h1Uk3eKhTYvyzTWs7PfFm
         dSPw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796970421; x=1797575221; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o6txRzjlLBNHnHycGdeLk3JEYvemJn3r8cCoo3ey4VA=;
        b=bTAo4AAZGafAnPmFsU0IU9u9rk9yjBqbKr9V0vThQd/p7dOfeABwedYPnq5r5oR7Qn
         0ufcCi3AcdGOvbBwJnLCw/lFn6B0//+y9XmjlHqS0vmGiuv1I5I+hyzpVaXrkffbIwAX
         zS1FU4b0wfkwQ71RkWTXH6FLWHxwI3Dmmr+Ye38CxRNhC/jg4tc9K/SGM8HBkrJ2eKhW
         Dyl8p2fZVv7y9bZfF38roCGcYR8KzLNEV9zpIoy6NbYPr1G7L1MI6EVhypLO+2NC4yMt
         7QjuDlyPxcNXe+bIYdBlKWZbQt+1qaNAbn7ngKda3mlWW1s3RyFFtlvAJye/jKqp43Nz
         dfWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796970421; x=1797575221;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o6txRzjlLBNHnHycGdeLk3JEYvemJn3r8cCoo3ey4VA=;
        b=BIgr0qapntWMe1aKfP3R53X45RjTvzuIRw8GwN9DZ+fo05Pn2ZytZSsflV+KxReodd
         VhQUa6P3ZDMkf+k3OqD2G0IIcTQLuigOct2IWBmg5w+rErhKMxXzsFXESZG2/i3EY1ro
         3eGExjNkTtdQ7M88Xqw0C8fZ7feQJ8MxnrNvAOAjJUbSm/eDCW5H6sxPOkxxe86mmoGk
         JEvssmBsVUjmJHKXexYKr7WDW1aqM/u1G6gFxmeV2E3r3upbal4iSLL/dtW1v4viAIY7
         OCIb547STRynUo6VtZQ1X/JbyXL2MOQAv7/6Ekt5Lr8tq74AUqJ0BY0dSjZGuDCnsFaD
         5EAA==
X-Forwarded-Encrypted: i=1; AL+hErEU5JhwD+7Mkcl+GP9l/WRmQ80BixVpKtZkkoc767UHj16+g3NelucmRMF1nAvtv9Q1Dxl2dzqBlTue@lists.linux.dev
X-Gm-Message-State: AB4q+uGFif02gR3/R874I7KFO7b2hTNjhymJP6oOaSh5Elk9GB2ZhlRB
	GgNee2xblUvEjFkvBZhzvHdpsqQAn3XRFFKfKHGVT7R2SDJPvTUzQuAqmcjx8FeLA9d6gN4jKs0
	y+lSWXDCC8cW9Ft3pzAKAbentn4h1EhXmLA+77yfa
X-Gm-Gg: AZFdTZerl/8jWiMB4mjxuOHk/DBRFG+1gd4yet1NIVUpMtG4LUGT02PGTXyVRfjiyI1
	LbU+D4ktm6RdkU5Oeq1pZOwiYCf9fpofSom3TQqZOshUd5WoxzH2NOKoMA+Vv0bqx5TZUI5SJ4z
	GADGS5/0iYoMA15C55VXzPtVfeMIle4k3ukA/q1R+rN1Vml3VyP8g0PlAMBDxq5zD6O6c94JEaX
	K5+j1TPVpNRpObA8n041mj1moATzNv5IB7RfitzzGvWQUvMRKTWjSYiC4lX7sQnsiYUjzBJKeF1
	qmv9AbW9wA5AbZOr/YP0H1I6Tz1NcVAz1fOoxDLTB7ZsT6DCLjbRPJ3VNgcJ1YoiJc5uD8/P+0I
	QSh3F6BB/fqr8Xf4keY/FlHT6xcch/EgWCwRqk+lWezM8+yLtDI+Pwvkluu+EozQ1Gf7HPI7odO
	E5jtWoBp3Uc3w=
X-Received: by 2002:aa7:cf8f:0:b0:6bc:c273:996b with SMTP id
 4fb4d7f45d1cf-6c2307a98afmr3815a12.31.1796970420858; Thu, 10 Dec 2026
 22:27:00 -0800 (PST)
X-Mailing-List: virtio-dev@lists.linux.dev
List-Id: <virtio-dev.lists.linux.dev>
List-Post: <mailto:virtio-dev@lists.linux.dev>
List-Help: <mailto:virtio-dev+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209164510.4145983-1-keiichiw@google.com> <20261210203401.GA401640@shajnocz.csb>
In-Reply-To: <20261210203401.GA401640@shajnocz.csb>
From: Joe Hattori <hattorij@google.com>
Date: Fri, 11 Dec 2026 15:26:48 +0900
X-Gm-Features: Aa3M54pww9aZ35rLwi6PKsX8FS-vTF3fC2J8gK_rgL0ha4QH0L1QKxN5nTTJcc0
Message-ID: <CAFD4b0jy3KOe-OTaFTaVJbhH4Jo7iyJ-dDV-2wruEcb5023Ajg@mail.gmail.com>
Subject: Re: [ANNOUNCE] lean-virtio: executable Lean 4 specification for
 VIRTIO 1.4
To: Stefan Hajnoczi <stefanha@redhat.com>
Cc: Keiichi Watanabe <keiichiw@google.com>, virtio-dev@lists.linux.dev, 
	virtualization@lists.linux.dev, qemu-devel@nongnu.org, 
	Jonathan Protzenko <protz@google.com>, Andrew Walbran <qwandor@google.com>, Dmitry Torokhov <dtor@google.com>, 
	Will Deacon <will@kernel.org>, "Michael S. Tsirkin" <mst@redhat.com>, Cornelia Huck <cohuck@redhat.com>, 
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>, Jason Wang <jasowang@redhat.com>, 
	Anatol Belski <anbelski@linux.microsoft.com>, Dylan Reid <dgreid@gmail.com>, 
	Daniel Verkamp <drv@meta.com>, siddharth.priya@uwaterloo.ca
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 5:34=E2=80=AFAM Stefan Hajnoczi <stefanha@redhat.co=
m> wrote:
>
> On Wed, Dec 09, 2026 at 10:45:10AM -0600, Keiichi Watanabe wrote:
> > Hi everyone,
> >
> > We are announcing lean-virtio [1], an open-source, executable Lean 4
> > specification of OASIS VIRTIO 1.4 CS01. It currently covers
> > Split/Packed virtqueues, Modern PCI/MMIO transports, and
> > Console/Entropy devices, and we plan to expand coverage going forward.
> > We also publish a side-by-side HTML viewer [2] mapping the OASIS text
> > to Lean (no Lean installation required):
> >
> > Repo:   https://github.com/google/lean-virtio
> > Viewer: https://google.github.io/lean-virtio/
> >
> > We see three main benefits to this approach:
> >
> > 1. Improving spec clarity and correctness through formalization
> >    Formalizing the OASIS text in Lean surfaced 26 ambiguities,
>
> Does "surfaced" mean they became apparent to the author while writing
> Lean or is there some formalization that detected the missing read
> barrier?

It is a mix of both. Some items became clear while writing the Lean
model, and others came from the formalization itself: failed proofs,
counterexamples, or testing against the executable spec.

The missing read barrier is one of the latter. We modeled the
virtqueue memory ordering under RC11 and tried to prove that the driver
never reads a stale used ring entry or buffer. The proof only goes
through with a driver barrier between reading used idx and reading the
entry, and the spec does not require one. Without it, Lean gives a
concrete execution where the driver sees the new used idx but reads the
old buffer contents [1].

For reference, I sent a patch that adds the requirement [2].

[1] https://github.com/google/lean-virtio/blob/2436f70e7bc29f81b7d1dbba15a5=
162a71c9fdfe/LeanVirtio/Proofs/Virtqueue/Ordering/Split.lean#L259
[2] https://lore.kernel.org/virtio-comment/20261211055004.115165-1-hattorij=
@google.com/

Thanks,
Joe
