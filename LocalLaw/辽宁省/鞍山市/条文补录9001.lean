import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第四十四条（节选）　市、县（市）人民代表大会常务委员会或者镇（乡）人民代表大会应当通过执法检查、听取专项工作报告等形式，依法对城乡规划的实施情况进行监督，
办理要求中的列举方式核对
-/
def check_57c46b0142f8_44 : Rule :=
  ⟨"市、县（市）人民代表大会常务委员会或者镇（乡）人民代表大会应当通过", ["执法检查", "听取专项工作报告"], "形式", "依法对城乡规划的实施情况进行监督"⟩
theorem rule_57c46b0142f8_44 (e : Evidence) :
    review check_57c46b0142f8_44 e = .listed ↔ matched check_57c46b0142f8_44 e :=
  listed_iff check_57c46b0142f8_44 e
example : tests check_57c46b0142f8_44 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第三十六条（节选）　司法行政、市场监管、工信、住建等行政管理部门，应当利用报刊杂志、广播电视、网络媒体、移动客户端、户外广告设施等媒介宣传文明行为规范，
办理要求中的列举方式核对
-/
def check_b1296230f444_36 : Rule :=
  ⟨"司法行政、市场监管、工信、住建等行政管理部门，应当利用", ["报刊杂志", "广播电视", "网络媒体", "移动客户端", "户外广告设施"], "媒介", "宣传文明行为规范"⟩
theorem rule_b1296230f444_36 (e : Evidence) :
    review check_b1296230f444_36 e = .listed ↔ matched check_b1296230f444_36 e :=
  listed_iff check_b1296230f444_36 e
example : tests check_b1296230f444_36 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《鞍山市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8d1762012fd
原文节选
第二十一条（节选）　海城市西部和台安县农田保护区采取植树种草、设置人工沙障和网格林带等措施，建立防风固沙防护体系，
列明手段与对应事项核对
-/
def check_bb56fd22be1f_21 : Rule :=
  ⟨"海城市西部和台安县农田保护区采取", ["植树种草", "设置人工沙障和网格林带"], "措施", "建立防风固沙防护体系"⟩
theorem rule_bb56fd22be1f_21 (e : Evidence) :
    review check_bb56fd22be1f_21 e = .listed ↔ matched check_bb56fd22be1f_21 e :=
  listed_iff check_bb56fd22be1f_21 e
example : tests check_bb56fd22be1f_21 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第十七条（节选）　市、县（市）区人民政府建立促进科技与金融结合的扶持机制，通过引导、激励、风险分担等方式鼓励金融资源向科技创新领域集聚，
列明手段与对应事项核对
-/
def check_fa3276c16b72_17 : Rule :=
  ⟨"市、县（市）区人民政府建立促进科技与金融结合的扶持机制，通过", ["引导", "激励", "风险分担"], "方式", "鼓励金融资源向科技创新领域集聚"⟩
theorem rule_fa3276c16b72_17 (e : Evidence) :
    review check_fa3276c16b72_17 e = .listed ↔ matched check_fa3276c16b72_17 e :=
  listed_iff check_fa3276c16b72_17 e
example : tests check_fa3276c16b72_17 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
