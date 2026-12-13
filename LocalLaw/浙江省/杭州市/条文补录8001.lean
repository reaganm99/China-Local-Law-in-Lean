import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第五十六条（节选）　除法律、行政法规另有规定外，街道办事处履行乡村建设相关职能的，适用本条例关于乡镇人民政府的规定。
另有规定例外核对
-/
def check_b5495c42a799_56 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，街道办事处履行乡村建设相关职能的，适用本条例关于乡镇人民政府的规定", .law, [.administrative], false⟩
theorem rule_b5495c42a799_56 (e : Evidence) :
    review check_b5495c42a799_56 e = branch check_b5495c42a799_56 ↔ matched check_b5495c42a799_56 e :=
  branch_iff check_b5495c42a799_56 e
example : tests check_b5495c42a799_56 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文节选
第十九条（节选）　禁止通过互联网、移动通讯等信息网络销售烟草制品，法律、法规、规章另有规定的除外。
另有规定例外核对
-/
def check_7fbaf7880c02_19 : Rule :=
  ⟨"禁止通过互联网、移动通讯等信息网络销售烟草制品，", "法律、法规、规章另有规定", "的除外", .law, [.regulation, .rules], false⟩
theorem rule_7fbaf7880c02_19 (e : Evidence) :
    review check_7fbaf7880c02_19 e = branch check_7fbaf7880c02_19 ↔ matched check_7fbaf7880c02_19 e :=
  branch_iff check_7fbaf7880c02_19 e
example : tests check_7fbaf7880c02_19 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第十六条（节选）　被征收房屋的用途按照不动产登记簿记载的用途确定，法律、法规另有规定的，依照其规定。
另有规定援引核对
-/
def check_054605e2efb7_16 : Rule :=
  ⟨"被征收房屋的用途按照不动产登记簿记载的用途确定，", "法律、法规另有规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_054605e2efb7_16 (e : Evidence) :
    review check_054605e2efb7_16 e = branch check_054605e2efb7_16 ↔ matched check_054605e2efb7_16 e :=
  branch_iff check_054605e2efb7_16 e
example : tests check_054605e2efb7_16 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第十五条（节选）　除法律、行政法规另有规定外，市场监督管理部门和电梯使用、维护保养单位不得向任何其他单位或者个人提供乘客的个人信息。
另有规定例外核对
-/
def check_def53be66664_15 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，市场监督管理部门和电梯使用、维护保养单位不得向任何其他单位或者个人提供乘客的个人信息", .law, [.administrative], false⟩
theorem rule_def53be66664_15 (e : Evidence) :
    review check_def53be66664_15 e = branch check_def53be66664_15 ↔ matched check_def53be66664_15 e :=
  branch_iff check_def53be66664_15 e
example : tests check_def53be66664_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第三十一条（节选）　电梯检验机构接到电梯使用单位定期检验要求后，应当在十个工作日内完成检验，当事人另有约定的除外。
另有约定例外核对
-/
def check_def53be66664_31 : Rule :=
  ⟨"电梯检验机构接到电梯使用单位定期检验要求后，应当在十个工作日内完成检验，", "当事人另有约定", "的除外", .agreement, [], false⟩
theorem rule_def53be66664_31 (e : Evidence) :
    review check_def53be66664_31 e = branch check_def53be66664_31 ↔ matched check_def53be66664_31 e :=
  branch_iff check_def53be66664_31 e
example : tests check_def53be66664_31 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第三十三条（节选）　除法律、法规另有规定外，监督检查的结果应当及时向社会公布。
另有规定例外核对
-/
def check_def53be66664_33 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，监督检查的结果应当及时向社会公布", .law, [.regulation], false⟩
theorem rule_def53be66664_33 (e : Evidence) :
    review check_def53be66664_33 e = branch check_def53be66664_33 ↔ matched check_def53be66664_33 e :=
  branch_iff check_def53be66664_33 e
example : tests check_def53be66664_33 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第二十七条（节选）　除法律另有规定外，不得违背本人意志进行确定其是否患有精神障碍的医学检查。
另有规定例外核对
-/
def check_75bf4d77c42c_27 : Rule :=
  ⟨"除", "法律另有规定", "外，不得违背本人意志进行确定其是否患有精神障碍的医学检查", .law, [], false⟩
theorem rule_75bf4d77c42c_27 (e : Evidence) :
    review check_75bf4d77c42c_27 e = branch check_75bf4d77c42c_27 ↔ matched check_75bf4d77c42c_27 e :=
  branch_iff check_75bf4d77c42c_27 e
example : tests check_75bf4d77c42c_27 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第十九条（节选）　禁止在车辆上安装或者使用可变式号牌、高音喇叭、大功率音响、光电设备、遮雨（阳）篷以及其他妨碍交通安全的装置，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_77762c64847f_19 : Rule :=
  ⟨"禁止在车辆上安装或者使用可变式号牌、高音喇叭、大功率音响、光电设备、遮雨（阳）篷以及其他妨碍交通安全的装置，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_77762c64847f_19 (e : Evidence) :
    review check_77762c64847f_19 e = branch check_77762c64847f_19 ↔ matched check_77762c64847f_19 e :=
  branch_iff check_77762c64847f_19 e
example : tests check_77762c64847f_19 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第三十条（节选）　任何单位和个人不得占用、损毁盲道及其配套设施，不得损毁或者擅自占用人行道、非机动车道，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_77762c64847f_30 : Rule :=
  ⟨"任何单位和个人不得占用、损毁盲道及其配套设施，不得损毁或者擅自占用人行道、非机动车道，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_77762c64847f_30 (e : Evidence) :
    review check_77762c64847f_30 e = branch check_77762c64847f_30 ↔ matched check_77762c64847f_30 e :=
  branch_iff check_77762c64847f_30 e
example : tests check_77762c64847f_30 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
