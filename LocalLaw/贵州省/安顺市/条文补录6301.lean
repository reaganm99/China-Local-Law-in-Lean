import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第六十四条（节选）　有关专门委员会和法制工作机构应当按照规定要求，将审查、研究、处理情况向提出审查要求或者建议的国家机关、社会团体、企业事业单位以及公民反馈，
明示办理依据核对
-/
def check_f014f29b09b3_64 : Rule :=
  ⟨"有关专门委员会和法制工作机构应当", false, "按照规定要求", "将审查、研究、处理情况向提出审查要求或者建议的国家机关、社会团体、企业事业单位以及公民反馈", .rules, false⟩
theorem rule_f014f29b09b3_64 (e : Evidence) :
    review check_f014f29b09b3_64 e = .met ↔ observed check_f014f29b09b3_64 e :=
  met_iff check_f014f29b09b3_64 e
example : tests check_f014f29b09b3_64 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文节选
第十七条（节选）　供水单位和自建供水设施的单位，应当按照管理权限加强对公共供水管网或者自建管网的维护管理，
明示办理依据核对
-/
def check_6a007f76af87_17 : Rule :=
  ⟨"供水单位和自建供水设施的单位，应当", false, "按照管理权限", "加强对公共供水管网或者自建管网的维护管理", .power, false⟩
theorem rule_6a007f76af87_17 (e : Evidence) :
    review check_6a007f76af87_17 e = .met ↔ observed check_6a007f76af87_17 e :=
  met_iff check_6a007f76af87_17 e
example : tests check_6a007f76af87_17 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

end LocalLaw.Supplement
