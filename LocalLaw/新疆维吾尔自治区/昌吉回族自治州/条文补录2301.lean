import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第三十三条（节选）　提案人向会议提出的议案，应当写明提案的理由及解决问题的方案，并向会议提供有关材料。
并列行为核对
-/
def check_6c7a4130b23d_33 : Rule := ⟨"提案人向会议提出的议案，", "写明提案的理由及解决问题的方案", .none, "向会议提供有关材料"⟩
theorem rule_6c7a4130b23d_33 (e : Evidence) :
    review check_6c7a4130b23d_33 e = .met ↔ fulfilled check_6c7a4130b23d_33 e :=
  met_iff check_6c7a4130b23d_33 e
example : tests check_6c7a4130b23d_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第三十六条（节选）　经主席团决定不列入会议议程的议案，由主席团交由自治州人民代表大会有关的专门委员会审议，有关专门委员会应当在大会闭会后三个月内提出审议结果的报告，提请自治州人民代表大会常务委员会审议，并印发自治州人民代表大会下次会议。
并列行为核对
-/
def check_6c7a4130b23d_36 : Rule := ⟨"经主席团决定不列入会议议程的议案，由主席团交由自治州人民代表大会有关的专门委员会审议，有关专门委员会", "在大会闭会后三个月内提出审议结果的报告，提请自治州人民代表大会常务委员会审议", .none, "印发自治州人民代表大会下次会议"⟩
theorem rule_6c7a4130b23d_36 (e : Evidence) :
    review check_6c7a4130b23d_36 e = .met ↔ fulfilled check_6c7a4130b23d_36 e :=
  met_iff check_6c7a4130b23d_36 e
example : tests check_6c7a4130b23d_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第十五条（节选）　天池管委会应当对天山天池风景名胜区古树名木、野生动植物、地形地貌、山体岩石、泉湖水体等自然景观和纪念性建筑、文物古迹、历史遗迹、园林等人文景观进行调查、监测与评价，建立风景名胜资源档案并落实风景名胜资源和自然生态环境的保护管理制度。
并列行为核对
-/
def check_0ca042374963_15 : Rule := ⟨"天池管委会", "对天山天池风景名胜区古树名木、野生动植物、地形地貌、山体岩石、泉湖水体等自然景观和纪念性建筑、文物古迹、历史遗迹、园林等人文景观进行调查、监测与评价，建立风景名胜资源档案", .none, "落实风景名胜资源和自然生态环境的保护管理制度"⟩
theorem rule_0ca042374963_15 (e : Evidence) :
    review check_0ca042374963_15 e = .met ↔ fulfilled check_0ca042374963_15 e :=
  met_iff check_0ca042374963_15 e
example : tests check_0ca042374963_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第二十五条（节选）　天池管委会应当在天山天池风景名胜区内设置规范的标识标牌，在险要部位设置安全设施和安全警示牌，并定期进行检查和维护。
并列时效核对
-/
def check_0ca042374963_25 : Rule := ⟨"天池管委会", "在天山天池风景名胜区内设置规范的标识标牌，在险要部位设置安全设施和安全警示牌", .timing "定期", "进行检查和维护"⟩
theorem rule_0ca042374963_25 (e : Evidence) :
    review check_0ca042374963_25 e = .met ↔ fulfilled check_0ca042374963_25 e :=
  met_iff check_0ca042374963_25 e
example : tests check_0ca042374963_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
