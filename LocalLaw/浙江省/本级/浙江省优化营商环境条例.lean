import Std

/- 《浙江省优化营商环境条例》
浙江省人民代表大会 · 索引公布日 2024-01-26，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
-/

namespace LocalLaw.«浙江省».«本级».«浙江省优化营商环境条例»

/- 原文
第十六条　省人民政府应当建立全省统一的公共资源交易平台，制定公共资源交易目录，并向社会公布。
除法律、法规另有规定外，列入公共资源交易目录的项目，应当依法采用招标、拍卖、挂牌等竞争性方式在公共资源交易平台进行交易。
公共资源交易平台应当依法公开交易程序、结果、监督等信息，优化场所、信息、档案和专家抽取等服务，保障市场主体及时获取有关信息并平等参与交易活动。
-/

/- 公共资源交易目录项目的交易方式和平台。目录内项目原则上应依法以竞争性方式在公共资源交易平台交易，法律、法规另有规定的情形除外。 -/
def meetsCatalogTransactionRule
    (cataloged statutoryException competitive publicPlatform : Bool) : Prop :=
  cataloged = true → statutoryException = false →
    competitive = true ∧ publicPlatform = true

theorem catalogProjectRequiresPlatform (competitive : Bool) :
    ¬ meetsCatalogTransactionRule true false competitive false := by
  intro rule
  have platform := (rule rfl rfl).2
  cases platform

example : meetsCatalogTransactionRule true false true true := by
  intro _ _
  exact ⟨rfl, rfl⟩

example : ¬ meetsCatalogTransactionRule true false false true := by
  intro rule
  have competitive := (rule rfl rfl).1
  cases competitive

example : meetsCatalogTransactionRule true true false false := by
  intro _ impossible
  cases impossible

/- 原文
第二十九条　市场主体申请行政机关出具相关证明或者实施其他赋予权益行为的，法律、法规、规章对实施该行为未作规定，但实施该行为不损害国家利益、社会公共利益和其他单位、个人合法权益的，行政机关可以依市场主体的申请予以实施。
-/

/- 未有规定的证明出具或其他赋予权益行为。在市场主体提出申请、法律法规规章未规定该行为且实施不损害三类受保护利益时，行政机关可依申请实施。 -/
def mayActOnUnregulatedApplication
    (requested unregulated harmsState harmsPublic harmsOthers : Bool) : Prop :=
  requested = true ∧ unregulated = true ∧ harmsState = false ∧
    harmsPublic = false ∧ harmsOthers = false

theorem publicHarmBarsArticle29Permission
    (requested unregulated harmsState harmsOthers : Bool) :
    ¬ mayActOnUnregulatedApplication requested unregulated harmsState true harmsOthers := by
  intro permission
  have noPublicHarm := permission.2.2.2.1
  cases noPublicHarm

example : mayActOnUnregulatedApplication true true false false false :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

example : ¬ mayActOnUnregulatedApplication true true false false true := by
  intro permission
  have noHarmToOthers := permission.2.2.2.2
  cases noHarmToOthers

end LocalLaw.«浙江省».«本级».«浙江省优化营商环境条例»
