import Std

/- 《佛山市文明行为促进条例》
佛山市人民代表大会常务委员会 · 索引公布日 2022-01-27，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
-/

namespace LocalLaw.«广东省».«佛山市».«佛山市文明行为促进条例»

/- 原文
第十七条　在维护网络文明方面，自觉遵守下列文明行为规范：
（一）使用文明语言，不得侮辱、诽谤他人；
（二）保守国家秘密，保护商业秘密，尊重他人隐私，未经授权，不得公开他人肖像、身份、家庭住址等个人信息；
（三）不得编造、散布虚假信息，不得发布、传播低俗、淫秽、暴力、恐怖、赌博等信息；
（四）尊重自主创新，不得侵犯他人知识产权；
（五）其他维护网络文明的行为规范。
-/

/- 网络文明规范中的授权例外。公开他人个人信息前应取得授权 -/
def unauthorizedDisclosure (online personalInfo disclosed authorized : Bool) : Bool :=
  online && personalInfo && disclosed && !authorized

theorem authorizationBlocksDisclosureViolation (online personalInfo disclosed : Bool) :
    unauthorizedDisclosure online personalInfo disclosed true = false := by
  simp [unauthorizedDisclosure]

example : unauthorizedDisclosure true true true false = true := by decide
example : unauthorizedDisclosure true true false false = false := by decide

/- 原文
第四十一条　违反本条例实施不文明行为，违法行为轻微并及时改正，没有造成危害后果的，不予行政处罚；初次违法且危害后果轻微并及时改正的，可以不予行政处罚。
违反本条例实施不文明行为，当事人自愿参加社会服务的，可以依法从轻处罚。
实施不文明行为，拒不改正或者多次违反的，依法从重处罚。
附  则
-/

/- 不文明行为的行政处罚裁量。轻微及时改正且无危害后果应不罚，初次且危害后果轻微并及时改正可不罚 -/
def mandatoryNoPenalty (minor timely noHarm : Bool) : Bool :=
  minor && timely && noHarm

def discretionaryNoPenalty (first timely slightHarm : Bool) : Bool :=
  first && timely && slightHarm

theorem noExemptionWithoutTimelyCorrection (minor noHarm first slightHarm : Bool) :
    mandatoryNoPenalty minor false noHarm = false ∧
      discretionaryNoPenalty first false slightHarm = false := by
  simp [mandatoryNoPenalty, discretionaryNoPenalty]

example : mandatoryNoPenalty true true true = true := by decide
example : discretionaryNoPenalty false true true = false := by decide

end LocalLaw.«广东省».«佛山市».«佛山市文明行为促进条例»
