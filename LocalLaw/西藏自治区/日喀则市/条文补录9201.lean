import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第二条（节选）　本办法所称执法检查，是指市人大常委会组织的对本行政区域内贯彻实施法律、法规以及上级和本级人民代表大会及其常务委员会的决议、决定的实施情况进行的检查。
术语与末尾属类同一对象核对
-/
def check_a497df2b440f_2 : Rule :=
  ⟨"执法检查", "市人大常委会组织的对本行政区域内贯彻实施法律、法规以及上级和本级人民代表大会及其常务委员会的决议、决定的实施情况进行", "检查", none⟩
theorem rule_a497df2b440f_2 (e : Evidence) :
    positive (review check_a497df2b440f_2 e) ↔ confirmed check_a497df2b440f_2 e :=
  positive_iff check_a497df2b440f_2 e
example : tests check_a497df2b440f_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第五十二条（节选）　本条例所称雅鲁藏布江干流是指日喀则市仲巴县境内杰马央宗冰川至日喀则拉萨交界处的仁布县帕当乡萨达村，流经仲巴县、萨嘎县、吉隆县、昂仁县、拉孜县、谢通门县、萨迦县、桑珠孜区、南木林县、仁布县的雅鲁藏布江主河段；
术语与末尾属类同一对象核对
-/
def check_9b3688ca4533_52 : Rule :=
  ⟨"雅鲁藏布江干流", "日喀则市仲巴县境内杰马央宗冰川至日喀则拉萨交界处的仁布县帕当乡萨达村，流经仲巴县、萨嘎县、吉隆县、昂仁县、拉孜县、谢通门县、萨迦县、桑珠孜区、南木林县、仁布县", "雅鲁藏布江主河段", none⟩
theorem rule_9b3688ca4533_52 (e : Evidence) :
    positive (review check_9b3688ca4533_52 e) ↔ confirmed check_9b3688ca4533_52 e :=
  positive_iff check_9b3688ca4533_52 e
example : tests check_9b3688ca4533_52 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
