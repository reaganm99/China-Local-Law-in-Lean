import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第七十一条（节选）　地方性法规解释应当依照本条例规定的立法程序，由主任会议决定列入常务委员会会议议程，经常务委员会会议审议并表决通过后，报请省人民代表大会常务委员会批准后实施。
报批后单项程序核对
-/
def check_36c6976a8d08_71 : Rule := ⟨"地方性法规解释应当依照本条例规定的立法程序，由主任会议决定列入常务委员会会议议程，经常务委员会会议审议并表决通过后，", "报请", "省人民代表大会常务委员会", .approval, .implement, none⟩
theorem rule_36c6976a8d08_71 (e : Evidence) : review check_36c6976a8d08_71 e = .met ↔ inOrder check_36c6976a8d08_71 e :=
  ordered_iff check_36c6976a8d08_71 e
example : tests check_36c6976a8d08_71 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第七条（节选）　港口、养殖、盐业、旅游等有关部门，依据海洋功能区划编制海域使用的行业规划，按照管理权限，报本级人民政府或者上级主管部门批准后实施。
报批后单项程序核对
-/
def check_b0d9c219fc9c_7 : Rule := ⟨"港口、养殖、盐业、旅游等有关部门，依据海洋功能区划编制海域使用的行业规划，按照管理权限，", "报", "本级人民政府或者上级主管部门", .approval, .implement, none⟩
theorem rule_b0d9c219fc9c_7 (e : Evidence) : review check_b0d9c219fc9c_7 e = .met ↔ inOrder check_b0d9c219fc9c_7 e :=
  ordered_iff check_b0d9c219fc9c_7 e
example : tests check_b0d9c219fc9c_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第十六条（节选）　划定的公益用海范围由海洋行政主管部门报本级人民政府批准后向社会公告。
报批后单项程序核对
-/
def check_b0d9c219fc9c_16 : Rule := ⟨"划定的公益用海范围由海洋行政主管部门", "报", "本级人民政府", .approval, .announce, none⟩
theorem rule_b0d9c219fc9c_16 (e : Evidence) : review check_b0d9c219fc9c_16 e = .met ↔ inOrder check_b0d9c219fc9c_16 e :=
  ordered_iff check_b0d9c219fc9c_16 e
example : tests check_b0d9c219fc9c_16 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《大连市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e
原文节选
第十二条（节选）　一般湿地名录由市人民政府自然资源主管部门会同市水行政、海洋、生态环境等有关部门依照省有关规定拟定，经专家论证并在政府网站公示，报市人民政府批准后发布。
报批后单项程序核对
-/
def check_417873be954a_12 : Rule := ⟨"一般湿地名录由市人民政府自然资源主管部门会同市水行政、海洋、生态环境等有关部门依照省有关规定拟定，经专家论证并在政府网站公示，", "报", "市人民政府", .approval, .release, none⟩
theorem rule_417873be954a_12 (e : Evidence) : review check_417873be954a_12 e = .met ↔ inOrder check_417873be954a_12 e :=
  ordered_iff check_417873be954a_12 e
example : tests check_417873be954a_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
