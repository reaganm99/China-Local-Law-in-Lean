import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第十三条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向主任会议报告。
及时办理
-/
def check_8c9aadab148a_13 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向主任会议报告"⟩
theorem rule_8c9aadab148a_13 (e : Evidence) :
    review check_8c9aadab148a_13 e = .complete ↔ fulfilled check_8c9aadab148a_13 e :=
  complete_iff check_8c9aadab148a_13 e
example : tests check_8c9aadab148a_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第六十一条（节选）　市人民代表大会及其常务委员会制定的法规和对法规作出的立法解释公布后，法规文本以及草案说明、审议结果报告等，应当及时在市人民代表大会常务委员会公报、《忻州日报》上刊登，
及时办理
-/
def check_d7404f1a78c8_61 : Rule := ⟨.time, "市人民代表大会及其常务委员会制定的法规和对法规作出的立法解释公布后，法规文本以及草案说明、审议结果报告等，", "及时", "在市人民代表大会常务委员会公报、《忻州日报》上刊登"⟩
theorem rule_d7404f1a78c8_61 (e : Evidence) :
    review check_d7404f1a78c8_61 e = .complete ↔ fulfilled check_d7404f1a78c8_61 e :=
  complete_iff check_d7404f1a78c8_61 e
example : tests check_d7404f1a78c8_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文节选
第二十四条（节选）　市、县（市、区）人民政府水行政主管部门应当会同自然资源、生态环境、住房和城乡建设、卫生和健康、地震等相关部门建立地热水资源监测系统，
会同办理
-/
def check_dd9d1d476297_24 : Rule := ⟨.joint, "市、县（市、区）人民政府水行政主管部门", "会同自然资源、生态环境、住房和城乡建设、卫生和健康、地震等相关部门", "建立地热水资源监测系统"⟩
theorem rule_dd9d1d476297_24 (e : Evidence) :
    review check_dd9d1d476297_24 e = .complete ↔ fulfilled check_dd9d1d476297_24 e :=
  complete_iff check_dd9d1d476297_24 e
example : tests check_dd9d1d476297_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第三十四条（节选）　户外广告设施和招牌画面出现污损、褪色、残缺、内容显示不完整或者其他严重影响市容情形的，相关设置人应当及时更新维护。
及时办理
-/
def check_67704c2485db_34 : Rule := ⟨.time, "户外广告设施和招牌画面出现污损、褪色、残缺、内容显示不完整或者其他严重影响市容情形的，相关设置人", "及时", "更新维护"⟩
theorem rule_67704c2485db_34 (e : Evidence) :
    review check_67704c2485db_34 e = .complete ↔ fulfilled check_67704c2485db_34 e :=
  complete_iff check_67704c2485db_34 e
example : tests check_67704c2485db_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第六条（节选）　有关部门应当向社会公布接受投诉、举报的方式，
社会公开
-/
def check_b9a31a5a3abc_6 : Rule := ⟨.publicNotice, "有关部门", "向社会", "公布接受投诉、举报的方式"⟩
theorem rule_b9a31a5a3abc_6 (e : Evidence) :
    review check_b9a31a5a3abc_6 e = .complete ↔ fulfilled check_b9a31a5a3abc_6 e :=
  complete_iff check_b9a31a5a3abc_6 e
example : tests check_b9a31a5a3abc_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《忻州市社区医疗服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2
原文节选
第六条（节选）　对在社区医疗服务工作中做出突出贡献的单位和个人，市、县（市、区）人民政府应当按照国家和省有关规定给予表彰和奖励。
依指定依据办理
-/
def check_84180c84804b_6 : Rule := ⟨.basis, "对在社区医疗服务工作中做出突出贡献的单位和个人，市、县（市、区）人民政府", "按照国家和省有关规定", "给予表彰和奖励"⟩
theorem rule_84180c84804b_6 (e : Evidence) :
    review check_84180c84804b_6 e = .complete ↔ fulfilled check_84180c84804b_6 e :=
  complete_iff check_84180c84804b_6 e
example : tests check_84180c84804b_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
原文节选
第七条（节选）　对节约用水成绩显著的单位和个人，市、县（市、区）人民政府应当按照国家和省有关规定给予表彰和奖励。
依指定依据办理
-/
def check_7661bf7ace8c_7 : Rule := ⟨.basis, "对节约用水成绩显著的单位和个人，市、县（市、区）人民政府", "按照国家和省有关规定", "给予表彰和奖励"⟩
theorem rule_7661bf7ace8c_7 (e : Evidence) :
    review check_7661bf7ace8c_7 e = .complete ↔ fulfilled check_7661bf7ace8c_7 e :=
  complete_iff check_7661bf7ace8c_7 e
example : tests check_7661bf7ace8c_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第二十一条（节选）　辟为参观游览区的长城，出现危及长城安全的情况，其管理者或者经营者应当立即暂停使用并依法采取整改措施。
立即办理
-/
def check_b2f38f12b7e2_21 : Rule := ⟨.time, "辟为参观游览区的长城，出现危及长城安全的情况，其管理者或者经营者", "立即", "暂停使用并依法采取整改措施"⟩
theorem rule_b2f38f12b7e2_21 (e : Evidence) :
    review check_b2f38f12b7e2_21 e = .complete ↔ fulfilled check_b2f38f12b7e2_21 e :=
  complete_iff check_b2f38f12b7e2_21 e
example : tests check_b2f38f12b7e2_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
