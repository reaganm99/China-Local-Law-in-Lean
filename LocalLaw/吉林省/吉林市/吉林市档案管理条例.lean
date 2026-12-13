import Std

/- 《吉林市档案管理条例》
吉林市人民代表大会常务委员会 · 索引公布日 2025-04-15，施行日 2025-04-15
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市档案管理条例»

/- 原文
第三条　本市行政区域内档案的收集、整理、保护、开发、利用及其相关管理活动适用于本条例。
-/

/- 档案活动。地域与活动类别共同确定适用范围 -/
inductive ArchiveActivity where
  | collect | organize | protect | develop | use | administer | unrelated
def archiveScope (inCity : Bool) : ArchiveActivity → Bool
  | .unrelated => false
  | _ => inCity
theorem localArchiveProtectionCovered :
    archiveScope true .protect = true := rfl
example : archiveScope true .administer = true := rfl
example : archiveScope false .protect = false := rfl

/- 原文
第二十五条　可以通过报纸、刊物、图书和广播、电视播放、公用计算机信息网络刊登档案原文，陈列、展览、公开出售档案复印件和复制品等形式公布档案。
-/

/- 列举的档案公布方式。列举纸媒、广播电视和公共网络传播原文以及展示和公开出售复制品 -/
inductive ArchivePublicationForm where
  | printOriginal | broadcastOriginal | publicNetworkOriginal
  | displayCopies | exhibitCopies | publicSaleOfCopies | other
def enumeratedPublication : ArchivePublicationForm → Bool
  | .other => false
  | _ => true
theorem networkPublicationEnumerated :
    enumeratedPublication .publicNetworkOriginal = true := rfl
example : enumeratedPublication .publicSaleOfCopies = true := rfl
example : enumeratedPublication .other = false := rfl

/- 原文
第三十六条　本条例自公告之日起施行。
-/

/- 施行日。公告日起施行，归档公布及施行日期均为2025年4月15日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def archiveCommencementReached (dateYYYYMMDD : Nat) : Bool :=
  decide (20250415 ≤ dateYYYYMMDD)
theorem archiveCommencementBoundary :
    archiveCommencementReached 20250414 = false ∧
      archiveCommencementReached 20250415 = true := ⟨rfl, rfl⟩
example : archiveCommencementReached 20250416 = true := rfl
example : archiveCommencementReached 20250413 = false := rfl

end LocalLaw.«吉林省».«吉林市».«吉林市档案管理条例»
