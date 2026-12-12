import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第七条（节选）　市、县（市）、区教育部门应当会同自然资源和规划、住房城乡建设等部门编制中小学校、幼儿园布局专项规划，
会同办理
-/
def check_66a9bb86ca12_7 : Rule := ⟨.joint, "市、县（市）、区教育部门", "会同自然资源和规划、住房城乡建设等部门", "编制中小学校、幼儿园布局专项规划"⟩
theorem rule_66a9bb86ca12_7 (e : Evidence) :
    review check_66a9bb86ca12_7 e = .complete ↔ fulfilled check_66a9bb86ca12_7 e :=
  complete_iff check_66a9bb86ca12_7 e
example : tests check_66a9bb86ca12_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《商丘市中心城区河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
原文节选
第十六条（节选）　水行政主管部门应当会同城市管理部门按照水质保护和人身安全要求，
会同办理
-/
def check_dc52aa856450_16 : Rule := ⟨.joint, "水行政主管部门", "会同城市管理部门", "按照水质保护和人身安全要求"⟩
theorem rule_dc52aa856450_16 (e : Evidence) :
    review check_dc52aa856450_16 e = .complete ↔ fulfilled check_dc52aa856450_16 e :=
  complete_iff check_dc52aa856450_16 e
example : tests check_dc52aa856450_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第二十条（节选）　交办情况和处理结果应当及时向提出意见建议的人民群众反馈。
及时办理
-/
def check_b7bcab7ca50f_20 : Rule := ⟨.time, "交办情况和处理结果", "及时", "向提出意见建议的人民群众反馈"⟩
theorem rule_b7bcab7ca50f_20 (e : Evidence) :
    review check_b7bcab7ca50f_20 e = .complete ↔ fulfilled check_b7bcab7ca50f_20 e :=
  complete_iff check_b7bcab7ca50f_20 e
example : tests check_b7bcab7ca50f_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第二十三条（节选）　县（市）、区人大常委会应当每年组织人大代表联络站工作人员参加业务学习培训。
逐年办理
-/
def check_b7bcab7ca50f_23 : Rule := ⟨.period, "县（市）、区人大常委会", "每年", "组织人大代表联络站工作人员参加业务学习培训"⟩
theorem rule_b7bcab7ca50f_23 (e : Evidence) :
    review check_b7bcab7ca50f_23 e = .complete ↔ fulfilled check_b7bcab7ca50f_23 e :=
  complete_iff check_b7bcab7ca50f_23 e
example : tests check_b7bcab7ca50f_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第七条（节选）　市、县（市）人民政府城市供水行政主管部门应当会同有关部门编制城市供水专项规划，
会同办理
-/
def check_ec39fe8976c3_7 : Rule := ⟨.joint, "市、县（市）人民政府城市供水行政主管部门", "会同有关部门", "编制城市供水专项规划"⟩
theorem rule_ec39fe8976c3_7 (e : Evidence) :
    review check_ec39fe8976c3_7 e = .complete ↔ fulfilled check_ec39fe8976c3_7 e :=
  complete_iff check_ec39fe8976c3_7 e
example : tests check_ec39fe8976c3_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第三十八条（节选）　二次供水水质不符合国家规定的饮用水标准的，二次供水设施管理单位应当立即停止供水，
立即办理
-/
def check_ec39fe8976c3_38 : Rule := ⟨.time, "二次供水水质不符合国家规定的饮用水标准的，二次供水设施管理单位", "立即", "停止供水"⟩
theorem rule_ec39fe8976c3_38 (e : Evidence) :
    review check_ec39fe8976c3_38 e = .complete ↔ fulfilled check_ec39fe8976c3_38 e :=
  complete_iff check_ec39fe8976c3_38 e
example : tests check_ec39fe8976c3_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第十二条（节选）　主要街道和重点区域建（构）筑物的责任人应当定期对建（构）筑物的外立面进行清洗、修饰，
周期办理
-/
def check_a6c9aa1e22f1_12 : Rule := ⟨.period, "主要街道和重点区域建（构）筑物的责任人", "定期", "对建（构）筑物的外立面进行清洗、修饰"⟩
theorem rule_a6c9aa1e22f1_12 (e : Evidence) :
    review check_a6c9aa1e22f1_12 e = .complete ↔ fulfilled check_a6c9aa1e22f1_12 e :=
  complete_iff check_a6c9aa1e22f1_12 e
example : tests check_a6c9aa1e22f1_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第二十四条（节选）　城市绿化养护管理单位应当定期修剪公共绿化的树木花草，
周期办理
-/
def check_a6c9aa1e22f1_24 : Rule := ⟨.period, "城市绿化养护管理单位", "定期", "修剪公共绿化的树木花草"⟩
theorem rule_a6c9aa1e22f1_24 (e : Evidence) :
    review check_a6c9aa1e22f1_24 e = .complete ↔ fulfilled check_a6c9aa1e22f1_24 e :=
  complete_iff check_a6c9aa1e22f1_24 e
example : tests check_a6c9aa1e22f1_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第三十二条（节选）　临街商铺等经营性场所的内部厕所在营业时间内应当免费对外开放。
免费办理
-/
def check_a6c9aa1e22f1_32 : Rule := ⟨.free, "临街商铺等经营性场所的内部厕所在营业时间内", "免费", "对外开放"⟩
theorem rule_a6c9aa1e22f1_32 (e : Evidence) :
    review check_a6c9aa1e22f1_32 e = .complete ↔ fulfilled check_a6c9aa1e22f1_32 e :=
  complete_iff check_a6c9aa1e22f1_32 e
example : tests check_a6c9aa1e22f1_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第二十九条（节选）　展览展示内容和解说词应当按照有关规定报送审定，
依指定依据办理
-/
def check_797cf8e6ff6f_29 : Rule := ⟨.basis, "展览展示内容和解说词", "按照有关规定", "报送审定"⟩
theorem rule_797cf8e6ff6f_29 (e : Evidence) :
    review check_797cf8e6ff6f_29 e = .complete ↔ fulfilled check_797cf8e6ff6f_29 e :=
  complete_iff check_797cf8e6ff6f_29 e
example : tests check_797cf8e6ff6f_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文节选
第八条（节选）　市、县（区）人民政府自然资源主管部门应当向社会公布受理举报的电话、信箱或者电子邮件地址等，
社会公开
-/
def check_7594c013bc0d_8 : Rule := ⟨.publicNotice, "市、县（区）人民政府自然资源主管部门", "向社会", "公布受理举报的电话、信箱或者电子邮件地址等"⟩
theorem rule_7594c013bc0d_8 (e : Evidence) :
    review check_7594c013bc0d_8 e = .complete ↔ fulfilled check_7594c013bc0d_8 e :=
  complete_iff check_7594c013bc0d_8 e
example : tests check_7594c013bc0d_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文节选
第九条（节选）　湿地资源调查结果应当及时向社会公布。
及时办理
-/
def check_7594c013bc0d_9 : Rule := ⟨.time, "湿地资源调查结果", "及时", "向社会公布"⟩
theorem rule_7594c013bc0d_9 (e : Evidence) :
    review check_7594c013bc0d_9 e = .complete ↔ fulfilled check_7594c013bc0d_9 e :=
  complete_iff check_7594c013bc0d_9 e
example : tests check_7594c013bc0d_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文节选
第十二条（节选）　市、县（区）人民政府自然资源主管部门应当会同有关部门按照黄河故道湿地保护专项规划，
会同办理
-/
def check_7594c013bc0d_12 : Rule := ⟨.joint, "市、县（区）人民政府自然资源主管部门", "会同有关部门", "按照黄河故道湿地保护专项规划"⟩
theorem rule_7594c013bc0d_12 (e : Evidence) :
    review check_7594c013bc0d_12 e = .complete ↔ fulfilled check_7594c013bc0d_12 e :=
  complete_iff check_7594c013bc0d_12 e
example : tests check_7594c013bc0d_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
