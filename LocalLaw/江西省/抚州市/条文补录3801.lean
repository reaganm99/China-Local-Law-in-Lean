import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《抚州市促进科技创新若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207519c720cc
原文节选
第十四条（节选）　市、县（区）人民政府应当按照国家有关规定探索建立职务科技成果赋权的管理制度，维护科研成果完成人或者团队合法权益。
依规办理核对
-/
def check_7ff552eea3f1_14 : Rule := ⟨"市、县（区）人民政府", none, .applyRule, "国家有关规定探索建立职务科技成果赋权的管理制度",
    "国家有关规定探索建立职务科技成果赋权的管理制度", [], some "维护科研成果完成人或者团队合法权益"⟩
theorem rule_7ff552eea3f1_14 (e : Evidence) :
    review check_7ff552eea3f1_14 e = .unmet ↔ gap check_7ff552eea3f1_14 e :=
  gap_iff check_7ff552eea3f1_14 e
example : tests check_7ff552eea3f1_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文节选
第三条（节选）　文明行为促进工作应当坚持法治和德治相结合、各司其职、社会参与、重在养成、奖惩并举的原则。
原则适用核对
-/
def check_fa826f46ec5b_3 : Rule := ⟨"文明行为促进工作", none, .principle, "法治和德治相结合、各司其职、社会参与、重在养成、奖惩并举的原则",
    "法治和德治相结合、各司其职、社会参与、重在养成、奖惩并举的原则", [], none⟩
theorem rule_fa826f46ec5b_3 (e : Evidence) :
    review check_fa826f46ec5b_3 e = .unmet ↔ gap check_fa826f46ec5b_3 e :=
  gap_iff check_fa826f46ec5b_3 e
example : tests check_fa826f46ec5b_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《抚州市门前三包管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc10ffe80264
原文节选
第四条（节选）　门前三包管理工作应当遵循统一领导、分级负责、属地管理、公众参与和社会监督相结合的原则。
原则适用核对
-/
def check_8a5e562fd23f_4 : Rule := ⟨"门前三包管理工作", none, .principle, "统一领导、分级负责、属地管理、公众参与和社会监督相结合的原则",
    "统一领导、分级负责、属地管理、公众参与和社会监督相结合的原则", [], none⟩
theorem rule_8a5e562fd23f_4 (e : Evidence) :
    review check_8a5e562fd23f_4 e = .unmet ↔ gap check_8a5e562fd23f_4 e :=
  gap_iff check_8a5e562fd23f_4 e
example : tests check_8a5e562fd23f_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
