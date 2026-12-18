Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797568927;
	b=spgqZJ0OHWQCpI/t5NzixXGvGIVqrkYOH+lDZ/zT63kP4SC8jH33zp3TlrHbFe9J39AK
	 qGPeNyMqQVX59qrIfmHJW5XqhvfyQ2vjNrLU27vcF7fpnR9c1UkGjkdAd3qDGIgJqx4cN
	 Sgh6/+aB+F/dGgT14vaQVRcIiNu7dS8ZZvGHPVhfDVnQkiNwCMleha8mscxYnCNKy8wbz
	 mmq+ywGmQqE5tSAkSGt5c4/r2yo562xJV7jOD7SnEYKu5dgvyrrzBvK6kdj+8AdID4CnR
	 NpjzUUoa3olUazEZT0NSn42j294Hqsd4bHuVrn2yFeu6bb+xvuCaYELsKqiWqF8cPSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=tSAgu86qF0rJ6rJR+ZzwuB9sOou60ATowbSfVLTE9sc=;
	b=Dcc6oCO7xPzb5zKZ2Yjr5RNZpfql9YENBr5nOEztZ5sbhAntkCKoBmazJ4DRWlt576M6
	 v52SaOtkL5aYpK2gTQ4c/UAaTWQkepeycliqOSWPJJ3Ejkw9Lvll6qiiKoTwh+ycPpXfI
	 6w+jpaXLdNnvwORDZKaztbAgSSqGJJYx9ktARR5EZWoZgKIay02zevL3fEAEzTL0BawCz
	 HlQtLBDWrQVSxi8ZYlcXKDYPuDmC0CMIWCncmutdA4lToPkEXqQFLthIE9fKa5cHbtGix
	 248JsfWz7lS2595HEMFGWITbs5xnjTdMBrpKdDaKx0VUF5GnFxKXHmjwB2Bma2feLQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="WDdswVs/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A766B606A32C
	for <virtio-dev@lists.linux.dev>; Fri, 18 Dec 2026 04:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A766B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WDdswVs/
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-194d0c31715so4021c88.0
        for <virtio-dev@lists.linux.dev>; Thu, 17 Dec 2026 20:42:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797568926; cv=none;
        d=google.com; s=arc-20260327;
        b=ctiXPkXzkGPH6YQPSIYUkCDmMBhJg5h5SyEWksKG95a9sifPNLxamZSEA0T7gubWnc
         4ZKUIwiaHcbTkYVLXvg5BcgJlOUOxdF+tDKG0+tV69sQsOZjyLg7VN4htjDv2eqQn1Z4
         uEEk5TC3csvAB2TNgxybAxZpiJuQJW9yrMNwhtPnlOhtCN7r+vttmZbYu65/TviOEvQ5
         4AZKJy3hUbi5YHECBQIweypScN8lFMxLjL1Bppj6r04/oAOk4FqPiG8CrECVzuecqUDU
         ++Oq/7n9tuzkLQQxIxcOoQl3hbMFkjzZtJExn8sDTx2f0DlIUhSmzHC200eyv6+0BARr
         /5rA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tSAgu86qF0rJ6rJR+ZzwuB9sOou60ATowbSfVLTE9sc=;
        fh=oOe+YXDRUtkNjI6Bdav+BBKAZvi1JeyRK6oqJNugZdA=;
        b=i3ltc9XRrwHPfD0n61ZbYexNZDnzdLeLPOs07q1utLc/pmCFONRRJaVL5hwXh0OyII
         UmPHQ3FOeg/axlYRwy3G8IQ2Wp4XQHgxBaom7tegzr8GptQaCIBKOKVwokyLrQXqoWDd
         tfyXUnMIDoYkC8Zu6PErWHOwCQu1noqthjUVMDJNFGVHwDodGEaLY0Gratj61HoqR53D
         4gtWUMcS/eS/IlYY9FWbtFf01gVfea6yuUene7H+ai8UQlvXz0vzu6cn3LSaPtIz/joK
         9Y+5V5mYZFMbyWSPYZkeE2QIrwaOOrlfFZikx4pikbLa4DhS5KNh2gLEbUCt3tQ1jKG9
         67lg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797568926; x=1798173726; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tSAgu86qF0rJ6rJR+ZzwuB9sOou60ATowbSfVLTE9sc=;
        b=WDdswVs/NZF/lyEJo0bsWgyFCGTtLdjDjKxwI47EF09wsEwQVFYDhI7pcQL1wJbMwV
         EGjpp8T6jMKuTnnk4qOpLPm6le8oxmDc+njSQj/zrrOr44HBraGxYG50jOq/h5QbZ7Hg
         l/JT6/mAQH78M+XKKri/nCDldesE+S6mT01OZYBrGNPPfiz0nmfotE+a+9ihcay/rO3T
         ktAvL8bWmdnNqDO//831ixAAtHoHRwSOnjE5k+M7ebOSWAMEW8Oqa6QoHt5D+Rllubki
         DnsuKd8srzZNonlMgLlnFzxAcDB1cG4Mc2Jq5FLbXj7ch7TwTeY9EIaHFbYONPjy+s6N
         VNTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568926; x=1798173726;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tSAgu86qF0rJ6rJR+ZzwuB9sOou60ATowbSfVLTE9sc=;
        b=MgbbJC+hw8+HeRiKJ/ts4Ik5ngPHaps0jiEBRKOa9wfqWPrkeJgVBVXEOtlLd4cb6N
         dxz2xTp717mT6haRczd9ReOlTdQu48xi741x71QoCD6ZHr071gTHbDauVetujYMWEMKP
         qVJoqJfqiPPeoOtpxAK/qHkEs5r9s4I1QC85VdK3mbdUDejO3H+asgGyJP49PBUz2cMG
         D+Tg8bs55euH8sXqe2Hhcr8nJh3SgUsPx8RWTPEETrWA/vzE6BJQKCHnsYGMWrK64efp
         H7xTa6thoZEwQp3HCt88trN4RWYsA+6vPIInAr8hSLYvlVpxJ1UVqVL7KtQyTrkbbfvC
         R2tw==
X-Gm-Message-State: AB4q+uHqUIFXkg6EwcgIY7dIYf1w6zFJsqr+6B0tI6dbnknr0eL82iay
	yV7s3ffbni3FcImezXUWjeQMXZL+wvquAh2tNfm+HecrRTURlAYtFWAO3QNcA9EFfPDHALS3ykx
	InY8C12KEvjGovU8jKFvQQjWSzX7HYWVeo5Qymwwx
X-Gm-Gg: AZFdTZcNzImCsgUa97dtXHmMyp/RMD9Bu14/Wtui6eMhHmtaT2FRtmBxW6zgJXgNw2d
	owJ7ZKpQhU3b2Pkc93RpArskB3Nu+YOnQCWNJ6PmxEnW1a+zs+JHEir3D+DQqCgVSHwW8L6TmQq
	/XoL6ie3hx1myul6HjbwN8ahh90kW+uc2hThLq7Xk83EtuY4gwI0rLQJNl7pLyJ+eDcHbr8maTs
	9JVP2u99RrwLFmp4U+QjmRmscjgNgiF0ytnC7CAs0QrpijdlbdfNmDSIs+yP415VHvSyt8cFlc/
	G85RrBrSTeq8e7XjsPdRRuq3rXmxuR/J0XcYTcjMzW0FrsjIDeKFlpInkEUzBPoff2+9a4pY1m/
	dOQWlxz+dqd6xKDnMASCILc6IMU4D0Gmxw7IRrG+FcpWqn8NJ0BPx222wtl9CsYkcfsfvhf7b+B
	ixq9U5fr4vwJ6Um6WaDNIJewekhoDSDhG9XvOmRBen2vOoT0Kv8l2C5aswF+le0v/nmYEsNukcV
	lsEbG8jKSGRiVH447OL9bGxvaI1pw==
X-Received: by 2002:a05:7022:420:b0:12c:be9:7ce with SMTP id
 a92af1059eb24-1bddbdf84f5mr466046c88.2.1797568924624; Thu, 17 Dec 2026
 20:42:04 -0800 (PST)
X-Mailing-List: virtio-dev@lists.linux.dev
List-Id: <virtio-dev.lists.linux.dev>
List-Post: <mailto:virtio-dev@lists.linux.dev>
List-Help: <mailto:virtio-dev+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209164510.4145983-1-keiichiw@google.com> <SJ0PR12MB6806F874413EDD3F720FB634DC5D2@SJ0PR12MB6806.namprd12.prod.outlook.com>
In-Reply-To: <SJ0PR12MB6806F874413EDD3F720FB634DC5D2@SJ0PR12MB6806.namprd12.prod.outlook.com>
From: Keiichi Watanabe <keiichiw@google.com>
Date: Fri, 18 Dec 2026 13:41:50 +0900
X-Gm-Features: Aa3M54ppW_02COk7UlsUEoZo1JJbY30RxMy8LiWuh7Jh7VgFHidM9RKXvxYw-7Y
Message-ID: <CANb2CJEZkj5z-hVA3UPyyCY8SiYpWssS5R7=9MSUpn_ednUF5A@mail.gmail.com>
Subject: Re: [ANNOUNCE] lean-virtio: executable Lean 4 specification for
 VIRTIO 1.4
To: Parav Pandit <parav@nvidia.com>
Cc: "virtio-dev@lists.linux.dev" <virtio-dev@lists.linux.dev>, 
	"virtualization@lists.linux.dev" <virtualization@lists.linux.dev>, 
	"qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, Joe Hattori <hattorij@google.com>, 
	Jonathan Protzenko <protz@google.com>, Andrew Walbran <qwandor@google.com>, Dmitry Torokhov <dtor@google.com>, 
	Will Deacon <will@kernel.org>, "Michael S. Tsirkin" <mst@redhat.com>, Cornelia Huck <cohuck@redhat.com>, 
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>, Jason Wang <jasowang@redhat.com>, 
	Anatol Belski <anbelski@linux.microsoft.com>, Dylan Reid <dgreid@gmail.com>, 
	Daniel Verkamp <drv@meta.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Parav,

On Thu, Dec 17, 2026 at 6:42=E2=80=AFPM Parav Pandit <parav@nvidia.com> wro=
te:
>
> Hi Keiichi,
>
> > From: Keiichi Watanabe <keiichiw@google.com>
> > Sent: 09 December 2026 10:15 PM
> >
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
> >    omissions, and spec bugs [3] -- for example, a missing read barrier
> >    in the Split used-ring consumer pseudocode (=C2=A72.7.8.3 / =C2=A72.=
7.14). We
> >    are happy to discuss them here and also plan to upstream
> >    clarification proposals to virtio-comment@. Proving theorems and
> >    witnesses over the formalization further shows that, at the spec
> >    level, the rules are mutually consistent once those issues are
> >    resolved.
> >
> > 2. Formal verification of implementations (WIP)
> >    Using Aeneas [4] to translate Rust to Lean 4, we are verifying both
> >    a guest driver (virtio-drivers [5]) and a VMM (crosvm [6]). Beyond
> >    spec conformance, we aim to prove safety under adversarial peers:
> >    e.g., that a VMM stays safe against a malicious guest (such as
> >    panic-freedom and termination, depending on the VMM and verifier),
> >    as well as driver safety under an untrusted host.
> >
> > 3. Using the spec as an executable oracle
> >    Because the Lean spec is executable, it compiles into a standalone
> >    oracle for differential testing. The repo includes a lightweight C99
> >    trace recorder and offline auditor (with a QEMU walkthrough [7], and
> >    no Lean linkage in the VMM/device under test). While existing
> >    fuzzing mostly targets crashes, this also catches subtler spec
> >    violations. It complements frameworks like virtio-villain [8];
> >    running its in-scope tests against lean-virtio helped cross-validate
> >    both the spec and a few edge-case test assumptions.
> >
> >
> > We have also run preliminary tests against several open-source VMMs and
> > guest drivers. We have started reporting the issues we found and will
> > continue reporting the rest to each project as we go.
> >
> > Feedback is very welcome!
> >
> Indeed, an interesting project for us too.
> The main part missing is device type specification validation, such as fo=
r virtio net, blk, console.
> Any plans to extend the project for those extensions?
> Would it be of your interest to accept contributions of such extension?

Thanks for the interest!

Yes to both.

In the current version, we have already formalized the console and
entropy (rng) devices as starting points. Both specifications are built
on a shared device framework (LeanVirtio/Spec/Device/Framework.lean),
which is designed to be reusable for other device types. Going forward,
we definitely plan to add broader device-type coverage, including widely
used devices such as virtio-blk and virtio-net.

We would also very much welcome external contributions, whether for new
device specifications, device-level conformance checks, or improvements
to the existing layers and tooling. Contribution guidelines and
verification checks are documented in CONTRIBUTING.md on GitHub, and we
are happy to collaborate on the design or review PRs.

Longer term, if this proves useful to the community and the VIRTIO TC,
we would love to explore making it a shared resource officially adopted
alongside the OASIS VIRTIO specification (e.g., as a companion formal
spec or validation reference). As a precedent, WebAssembly officially
adopted SpecTec [1] to maintain a machine-checked formal specification
alongside its prose specification. Likewise, having a machine-checkable
specification for VIRTIO would be valuable for ensuring new device types
and extensions are well-defined, catching ambiguities early, and
validating implementations.

If you have specific device types or spec extensions in mind that you
would be interested in prioritizing or contributing to, we'd love to
hear about them.

Best regards,
Keiichi

[1] https://webassembly.org/news/2025-03-27-spectec/


>
>
> > Best regards,
> > Keiichi Watanabe and Joe Hattori
> >
> > [1] https://github.com/google/lean-virtio
> > [2] https://google.github.io/lean-virtio/
> > [3] https://google.github.io/lean-virtio/?view=3Dambs
> > [4] https://github.com/AeneasVerif/aeneas
> > [5] https://github.com/rcore-os/virtio-drivers
> > [6] https://github.com/google/crosvm
> > [7] https://github.com/google/lean-virtio/blob/main/conformance/auditor=
/QEMU_GUIDE.md
> > [8] https://github.com/weltling/virtio-villain
>
