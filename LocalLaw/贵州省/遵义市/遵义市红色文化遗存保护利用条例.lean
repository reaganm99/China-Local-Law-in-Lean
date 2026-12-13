import Std

/- 《遵义市红色文化遗存保护利用条例》
遵义市人民代表大会常务委员会 · 索引公布日 2025-12-10，施行日 2026-01-15
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
-/

namespace LocalLaw.«贵州省».«遵义市».«遵义市红色文化遗存保护利用条例»

/- 原文
第六条　市级红色资源保护管理利用工作联席会议组建红色资源保护管理利用专家委员会，为红色文化遗存保护利用工作提供咨询、论证等。
-/

/- 专家委员会。组建后应提供咨询与论证。 -/
def expertSupport (consultation assessment : Bool) : Bool :=
  consultation && assessment
theorem consultation_alone_insufficient : expertSupport true false = false := rfl
example : expertSupport true true = true := rfl
example : expertSupport false true = false := rfl

/- 原文
第二十四条　红色文化遗存的展览陈列内容和解说词应当准确、完整、权威，并按照国家有关规定履行报批或者备案手续，涉及爱国主义教育、烈士纪念、文物等相关工作的应当征求宣传、退役军人事务、文化和旅游（文物）等部门意见。
-/

/- 展陈与解说的报批备案。根据应适用的国家规定核对相应程序。 -/
def exhibitProcedure (requiresApproval approved filed : Bool) : Bool :=
  if requiresApproval then approved else filed
theorem filing_does_not_complete_approval : exhibitProcedure true false true = false := rfl
example : exhibitProcedure true true false = true := rfl
example : exhibitProcedure false false false = false := rfl

/- 原文
第二十六条　违反本条例第十五条第七项、第八项、第九项规定的，保护责任人应当及时劝阻；不听劝阻的，由文化和旅游（文物）部门给予批评教育，责令改正；构成违反治安管理行为的，由公安机关依法给予处罚。
-/

/- 保护责任人劝阻。第十五条第七至九项的违反行为触发及时劝阻。 -/
def remonstranceRequired (item : Nat) (violated : Bool) : Bool :=
  violated && (7 ≤ item && item ≤ 9)
theorem eighth_item_triggers_remonstrance : remonstranceRequired 8 true = true := rfl
example : remonstranceRequired 9 true = true := rfl
example : remonstranceRequired 6 true = false := rfl

end LocalLaw.«贵州省».«遵义市».«遵义市红色文化遗存保护利用条例»
