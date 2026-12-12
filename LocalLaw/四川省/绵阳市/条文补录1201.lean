import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第五十六条（节选）　地方性法规公布后，其公告、法规文本以及法规草案的说明、审议结果报告等，应当及时在绵阳市人民代表大会常务委员会公报、绵阳日报以及绵阳人大网上刊载。
及时办理
-/
def check_72594047bd5b_56 : Rule := ⟨.time, "地方性法规公布后，其公告、法规文本以及法规草案的说明、审议结果报告等，", "及时", "在绵阳市人民代表大会常务委员会公报、绵阳日报以及绵阳人大网上刊载"⟩
theorem rule_72594047bd5b_56 (e : Evidence) :
    review check_72594047bd5b_56 e = .complete ↔ fulfilled check_72594047bd5b_56 e :=
  complete_iff check_72594047bd5b_56 e
example : tests check_72594047bd5b_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第四条（节选）　县（市、区）人民政府应当及时将划定或者调整的重点管理区的具体范围向社会公布。
及时办理
-/
def check_f16a70cecd1a_4 : Rule := ⟨.time, "县（市、区）人民政府", "及时", "将划定或者调整的重点管理区的具体范围向社会公布"⟩
theorem rule_f16a70cecd1a_4 (e : Evidence) :
    review check_f16a70cecd1a_4 e = .complete ↔ fulfilled check_f16a70cecd1a_4 e :=
  complete_iff check_f16a70cecd1a_4 e
example : tests check_f16a70cecd1a_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第十八条（节选）　免疫证、养犬登记证、犬牌遗失或者损毁的，养犬人应当及时申请补办。
及时办理
-/
def check_f16a70cecd1a_18 : Rule := ⟨.time, "免疫证、养犬登记证、犬牌遗失或者损毁的，养犬人", "及时", "申请补办"⟩
theorem rule_f16a70cecd1a_18 (e : Evidence) :
    review check_f16a70cecd1a_18 e = .complete ↔ fulfilled check_f16a70cecd1a_18 e :=
  complete_iff check_f16a70cecd1a_18 e
example : tests check_f16a70cecd1a_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第七条（节选）　市、县（市、区）人民政府农业农村主管部门应当会同同级自然资源规划、住房城乡建设等主管部门编制农村人居环境治理规划或者方案，
会同办理
-/
def check_6b618fdf92f3_7 : Rule := ⟨.joint, "市、县（市、区）人民政府农业农村主管部门", "会同同级自然资源规划、住房城乡建设等主管部门", "编制农村人居环境治理规划或者方案"⟩
theorem rule_6b618fdf92f3_7 (e : Evidence) :
    review check_6b618fdf92f3_7 e = .complete ↔ fulfilled check_6b618fdf92f3_7 e :=
  complete_iff check_6b618fdf92f3_7 e
example : tests check_6b618fdf92f3_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第四十三条（节选）　电力、通信、广播电视等运营单位应当及时对存在安全隐患或者废弃的管线、杆体、箱体进行整理、清理，
及时办理
-/
def check_6b618fdf92f3_43 : Rule := ⟨.time, "电力、通信、广播电视等运营单位", "及时", "对存在安全隐患或者废弃的管线、杆体、箱体进行整理、清理"⟩
theorem rule_6b618fdf92f3_43 (e : Evidence) :
    review check_6b618fdf92f3_43 e = .complete ↔ fulfilled check_6b618fdf92f3_43 e :=
  complete_iff check_6b618fdf92f3_43 e
example : tests check_6b618fdf92f3_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第四十四条（节选）　县（市、区）人民政府民政主管部门应当会同有关部门加强和规范农村公益性墓地建设，
会同办理
-/
def check_6b618fdf92f3_44 : Rule := ⟨.joint, "县（市、区）人民政府民政主管部门", "会同有关部门", "加强和规范农村公益性墓地建设"⟩
theorem rule_6b618fdf92f3_44 (e : Evidence) :
    review check_6b618fdf92f3_44 e = .complete ↔ fulfilled check_6b618fdf92f3_44 e :=
  complete_iff check_6b618fdf92f3_44 e
example : tests check_6b618fdf92f3_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第二十八条（节选）　历史建筑存在损毁危险，保护责任人应当立即采取保护措施，
立即办理
-/
def check_08d775fd3901_28 : Rule := ⟨.time, "历史建筑存在损毁危险，保护责任人", "立即", "采取保护措施"⟩
theorem rule_08d775fd3901_28 (e : Evidence) :
    review check_08d775fd3901_28 e = .complete ↔ fulfilled check_08d775fd3901_28 e :=
  complete_iff check_08d775fd3901_28 e
example : tests check_08d775fd3901_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第十一条（节选）　县（市、区）人民政府文物主管部门应当会同相关行政主管部门开展历史文化遗址调查。
会同办理
-/
def check_c2bddb678f07_11 : Rule := ⟨.joint, "县（市、区）人民政府文物主管部门", "会同相关行政主管部门", "开展历史文化遗址调查"⟩
theorem rule_c2bddb678f07_11 (e : Evidence) :
    review check_c2bddb678f07_11 e = .complete ↔ fulfilled check_c2bddb678f07_11 e :=
  complete_iff check_c2bddb678f07_11 e
example : tests check_c2bddb678f07_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第二十四条（节选）　市、县（市、区）人民政府文物主管部门应当会同相关行政主管部门根据历史文化遗址保护的需要，
会同办理
-/
def check_c2bddb678f07_24 : Rule := ⟨.joint, "市、县（市、区）人民政府文物主管部门", "会同相关行政主管部门", "根据历史文化遗址保护的需要"⟩
theorem rule_c2bddb678f07_24 (e : Evidence) :
    review check_c2bddb678f07_24 e = .complete ↔ fulfilled check_c2bddb678f07_24 e :=
  complete_iff check_c2bddb678f07_24 e
example : tests check_c2bddb678f07_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第三十五条（节选）　市、县（市、区）人民政府及有关部门、精神文明建设办事机构应当按照有关规定组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动，
依指定依据办理
-/
def check_b44bda08991f_35 : Rule := ⟨.basis, "市、县（市、区）人民政府及有关部门、精神文明建设办事机构", "按照有关规定", "组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动"⟩
theorem rule_b44bda08991f_35 (e : Evidence) :
    review check_b44bda08991f_35 e = .complete ↔ fulfilled check_b44bda08991f_35 e :=
  complete_iff check_b44bda08991f_35 e
example : tests check_b44bda08991f_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第四十条（节选）　机场、车站、医院、大型商场、风景名胜区等公共场所应当按照有关规定设置无障碍设施，
依指定依据办理
-/
def check_b44bda08991f_40 : Rule := ⟨.basis, "机场、车站、医院、大型商场、风景名胜区等公共场所", "按照有关规定", "设置无障碍设施"⟩
theorem rule_b44bda08991f_40 (e : Evidence) :
    review check_b44bda08991f_40 e = .complete ↔ fulfilled check_b44bda08991f_40 e :=
  complete_iff check_b44bda08991f_40 e
example : tests check_b44bda08991f_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第三十五条（节选）　水电站运营单位应当及时清除大坝（水闸）管理范围内的水面漂浮物和有害水生植物，
及时办理
-/
def check_958467b713fd_35 : Rule := ⟨.time, "水电站运营单位", "及时", "清除大坝（水闸）管理范围内的水面漂浮物和有害水生植物"⟩
theorem rule_958467b713fd_35 (e : Evidence) :
    review check_958467b713fd_35 e = .complete ↔ fulfilled check_958467b713fd_35 e :=
  complete_iff check_958467b713fd_35 e
example : tests check_958467b713fd_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第七条（节选）　市、县（市）人民政府住房和城乡建设主管部门应当会同同级自然资源和规划、水行政等主管部门编制海绵城市专项规划，
会同办理
-/
def check_660871b695af_7 : Rule := ⟨.joint, "市、县（市）人民政府住房和城乡建设主管部门", "会同同级自然资源和规划、水行政等主管部门", "编制海绵城市专项规划"⟩
theorem rule_660871b695af_7 (e : Evidence) :
    review check_660871b695af_7 e = .complete ↔ fulfilled check_660871b695af_7 e :=
  complete_iff check_660871b695af_7 e
example : tests check_660871b695af_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
