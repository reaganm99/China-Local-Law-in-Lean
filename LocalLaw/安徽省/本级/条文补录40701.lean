import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第十三条（节选）　常委会召开分组会议或者联组会议审议专项工作报告，"一府两院"负责人或者有关部门主要负责人应当到会听取意见，回答询问。
公共服务的适用对象、机构任务与政策范围
-/
-- 审议专项工作报告时有关负责人到会的任务。第一项取「分组会议」这类主体或条件，第二项取「听取意见」这类对应事项。
def listedPair_00c214b84e8b_13 (scope item : String) : Bool :=
  (["分组会议", "联组会议"] : List String).contains scope && (["听取意见", "回答询问"] : List String).contains item
theorem rule_00c214b84e8b_13 (s i : String) :
    listedPair_00c214b84e8b_13 s i = true ↔ s ∈ (["分组会议", "联组会议"] : List String) ∧ i ∈ (["听取意见", "回答询问"] : List String) := by
  simp only [listedPair_00c214b84e8b_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_00c214b84e8b_13 "分组会议" "听取意见" = true := by decide
example : listedPair_00c214b84e8b_13 "联组会议" "回答询问" = true := by decide
example : listedPair_00c214b84e8b_13 "分组会议" "未列事项" = false := by decide
example : listedPair_00c214b84e8b_13 "未列对象" "回答询问" = false := by decide

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第十六条（节选）　政府指导价、政府定价的定价权限和具体适用范围，以中央定价目录和本省定价目录为依据。
公共服务的适用对象、机构任务与政策范围
-/
-- 确定定价权限和具体适用范围的两级目录。第一项取「政府指导价」这类主体或条件，第二项取「中央定价目录」这类对应事项。
def listedPair_a3d6ad48f021_16 (scope item : String) : Bool :=
  (["政府指导价", "政府定价"] : List String).contains scope && (["中央定价目录", "本省定价目录"] : List String).contains item
theorem rule_a3d6ad48f021_16 (s i : String) :
    listedPair_a3d6ad48f021_16 s i = true ↔ s ∈ (["政府指导价", "政府定价"] : List String) ∧ i ∈ (["中央定价目录", "本省定价目录"] : List String) := by
  simp only [listedPair_a3d6ad48f021_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a3d6ad48f021_16 "政府指导价" "中央定价目录" = true := by decide
example : listedPair_a3d6ad48f021_16 "政府定价" "本省定价目录" = true := by decide
example : listedPair_a3d6ad48f021_16 "政府指导价" "未列事项" = false := by decide
example : listedPair_a3d6ad48f021_16 "未列对象" "本省定价目录" = false := by decide

/- 《安徽省全民国防教育条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d012870fde
原文节选
第三条（节选）　国防教育是对公民进行以爱国主义为核心的国防观念、国防理论、国防知识的全民性教育，目的是增强公民国防意识，启发公民自觉履行保卫社会主义祖国和其它国防义务。
公共服务的适用对象、机构任务与政策范围
-/
-- 对公民开展全民教育的内容。第一项取「国防教育」这类主体或条件，第二项取「国防观念」这类对应事项。
def listedPair_d6a58bc94946_3 (scope item : String) : Bool :=
  (["国防教育"] : List String).contains scope && (["国防观念", "国防理论", "国防知识"] : List String).contains item
theorem rule_d6a58bc94946_3 (s i : String) :
    listedPair_d6a58bc94946_3 s i = true ↔ s ∈ (["国防教育"] : List String) ∧ i ∈ (["国防观念", "国防理论", "国防知识"] : List String) := by
  simp only [listedPair_d6a58bc94946_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d6a58bc94946_3 "国防教育" "国防观念" = true := by decide
example : listedPair_d6a58bc94946_3 "国防教育" "国防知识" = true := by decide
example : listedPair_d6a58bc94946_3 "国防教育" "未列事项" = false := by decide
example : listedPair_d6a58bc94946_3 "未列对象" "国防知识" = false := by decide

/- 《安徽省全民国防教育条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d012870fde
原文节选
第四条（节选）　国防教育是国民教育的重要组成部分，应纳入整个国民教育体系。
公共服务的适用对象、机构任务与政策范围
-/
-- 应纳入的教育体系。第一项取「国防教育」这类主体或条件，第二项取「整个国民教育体系」这类对应事项。
def listedPair_d6a58bc94946_4 (scope item : String) : Bool :=
  (["国防教育"] : List String).contains scope && (["整个国民教育体系"] : List String).contains item
theorem rule_d6a58bc94946_4 (s i : String) :
    listedPair_d6a58bc94946_4 s i = true ↔ s ∈ (["国防教育"] : List String) ∧ i ∈ (["整个国民教育体系"] : List String) := by
  simp only [listedPair_d6a58bc94946_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d6a58bc94946_4 "国防教育" "整个国民教育体系" = true := by decide
example : listedPair_d6a58bc94946_4 "国防教育" "整个国民教育体系" = true := by decide
example : listedPair_d6a58bc94946_4 "国防教育" "未列事项" = false := by decide
example : listedPair_d6a58bc94946_4 "未列对象" "整个国民教育体系" = false := by decide

/- 《安徽省全民国防教育条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d012870fde
原文节选
第二十条（节选）　对拒不接受国防教育的公民应给予批评教育。
公共服务的适用对象、机构任务与政策范围
-/
-- 个人分支的处理方式。第一项取「拒不接受国防教育的公民」这类主体或条件，第二项取「批评教育」这类对应事项。
def listedPair_d6a58bc94946_20 (scope item : String) : Bool :=
  (["拒不接受国防教育的公民"] : List String).contains scope && (["批评教育"] : List String).contains item
theorem rule_d6a58bc94946_20 (s i : String) :
    listedPair_d6a58bc94946_20 s i = true ↔ s ∈ (["拒不接受国防教育的公民"] : List String) ∧ i ∈ (["批评教育"] : List String) := by
  simp only [listedPair_d6a58bc94946_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d6a58bc94946_20 "拒不接受国防教育的公民" "批评教育" = true := by decide
example : listedPair_d6a58bc94946_20 "拒不接受国防教育的公民" "批评教育" = true := by decide
example : listedPair_d6a58bc94946_20 "拒不接受国防教育的公民" "未列事项" = false := by decide
example : listedPair_d6a58bc94946_20 "未列对象" "批评教育" = false := by decide

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第三十八条（节选）　调解协议的效力确认适用有关法律的规定。
公共服务的适用对象、机构任务与政策范围
-/
-- 规范适用事项及所引规范类别。第一项取「调解协议的效力确认」这类主体或条件，第二项取「有关法律」这类对应事项。
def listedPair_45e59abc919f_38 (scope item : String) : Bool :=
  (["调解协议的效力确认"] : List String).contains scope && (["有关法律"] : List String).contains item
theorem rule_45e59abc919f_38 (s i : String) :
    listedPair_45e59abc919f_38 s i = true ↔ s ∈ (["调解协议的效力确认"] : List String) ∧ i ∈ (["有关法律"] : List String) := by
  simp only [listedPair_45e59abc919f_38, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_45e59abc919f_38 "调解协议的效力确认" "有关法律" = true := by decide
example : listedPair_45e59abc919f_38 "调解协议的效力确认" "有关法律" = true := by decide
example : listedPair_45e59abc919f_38 "调解协议的效力确认" "未列事项" = false := by decide
example : listedPair_45e59abc919f_38 "未列对象" "有关法律" = false := by decide

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第十六条（节选）　城市地铁、隧道、综合管廊等基础设施及其他地下工程的建设，应当兼顾人民防空需要，符合人民防空防护标准。
公共服务的适用对象、机构任务与政策范围
-/
-- 建设时应兼顾的需求。第一项取「城市地铁」这类主体或条件，第二项取「人民防空需要」这类对应事项。
def listedPair_13a30ea78c84_16 (scope item : String) : Bool :=
  (["城市地铁", "隧道", "综合管廊"] : List String).contains scope && (["人民防空需要"] : List String).contains item
theorem rule_13a30ea78c84_16 (s i : String) :
    listedPair_13a30ea78c84_16 s i = true ↔ s ∈ (["城市地铁", "隧道", "综合管廊"] : List String) ∧ i ∈ (["人民防空需要"] : List String) := by
  simp only [listedPair_13a30ea78c84_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_13a30ea78c84_16 "城市地铁" "人民防空需要" = true := by decide
example : listedPair_13a30ea78c84_16 "综合管廊" "人民防空需要" = true := by decide
example : listedPair_13a30ea78c84_16 "城市地铁" "未列事项" = false := by decide
example : listedPair_13a30ea78c84_16 "未列对象" "人民防空需要" = false := by decide

/- 《安徽省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f0ccecb412ef
原文节选
第十条（节选）　各级国家农业技术推广机构属于公共服务机构，除应当履行《中华人民共和国农业技术推广法》规定的公益性职责外，还应当做好下列公益性工作：（一）组织推广农药和化肥减量增效技术、农业面源污染防治技术；
公共服务的适用对象、机构任务与政策范围
-/
-- 首句确定的机构性质。第一项取「各级国家农业技术推广机构」这类主体或条件，第二项取「公共服务机构」这类对应事项。
def listedPair_071f394fdd6b_10 (scope item : String) : Bool :=
  (["各级国家农业技术推广机构"] : List String).contains scope && (["公共服务机构"] : List String).contains item
theorem rule_071f394fdd6b_10 (s i : String) :
    listedPair_071f394fdd6b_10 s i = true ↔ s ∈ (["各级国家农业技术推广机构"] : List String) ∧ i ∈ (["公共服务机构"] : List String) := by
  simp only [listedPair_071f394fdd6b_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_071f394fdd6b_10 "各级国家农业技术推广机构" "公共服务机构" = true := by decide
example : listedPair_071f394fdd6b_10 "各级国家农业技术推广机构" "公共服务机构" = true := by decide
example : listedPair_071f394fdd6b_10 "各级国家农业技术推广机构" "未列事项" = false := by decide
example : listedPair_071f394fdd6b_10 "未列对象" "公共服务机构" = false := by decide

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第三十九条（节选）　地上附着物和青苗等补偿费归地上附着物和青苗等的所有权人所有。
公共服务的适用对象、机构任务与政策范围
-/
-- 各该对象的补偿费归其所有权人。第一项取「地上附着物」这类主体或条件，第二项取「所有权人」这类对应事项。
def listedPair_9f8569187095_39 (scope item : String) : Bool :=
  (["地上附着物", "青苗"] : List String).contains scope && (["所有权人"] : List String).contains item
theorem rule_9f8569187095_39 (s i : String) :
    listedPair_9f8569187095_39 s i = true ↔ s ∈ (["地上附着物", "青苗"] : List String) ∧ i ∈ (["所有权人"] : List String) := by
  simp only [listedPair_9f8569187095_39, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9f8569187095_39 "地上附着物" "所有权人" = true := by decide
example : listedPair_9f8569187095_39 "青苗" "所有权人" = true := by decide
example : listedPair_9f8569187095_39 "地上附着物" "未列事项" = false := by decide
example : listedPair_9f8569187095_39 "未列对象" "所有权人" = false := by decide

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第三十九条（节选）　为公民逃避兵役义务或者参军入伍出具虚假材料的，依法予以处理。
公共服务的适用对象、机构任务与政策范围
-/
-- 为公民就所列事项出具虚假材料触发依法处理。第一项取「逃避兵役义务」这类主体或条件，第二项取「出具虚假材料」这类对应事项。
def listedPair_57076d6f3e8a_39 (scope item : String) : Bool :=
  (["逃避兵役义务", "参军入伍"] : List String).contains scope && (["出具虚假材料"] : List String).contains item
theorem rule_57076d6f3e8a_39 (s i : String) :
    listedPair_57076d6f3e8a_39 s i = true ↔ s ∈ (["逃避兵役义务", "参军入伍"] : List String) ∧ i ∈ (["出具虚假材料"] : List String) := by
  simp only [listedPair_57076d6f3e8a_39, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_57076d6f3e8a_39 "逃避兵役义务" "出具虚假材料" = true := by decide
example : listedPair_57076d6f3e8a_39 "参军入伍" "出具虚假材料" = true := by decide
example : listedPair_57076d6f3e8a_39 "逃避兵役义务" "未列事项" = false := by decide
example : listedPair_57076d6f3e8a_39 "未列对象" "出具虚假材料" = false := by decide

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第十七条（节选）　提倡在扶贫济困、帮老助残、支教助学、公共文化、卫生健康、拥军优属、生态环境保护、治安防范、防灾减灾救灾、赛会服务、科技服务、法律服务、社区服务、文明创建、文明旅游等方面，以及应对突发事件、大型社会活动中开展志愿服务活动。
公共服务的适用对象、机构任务与政策范围
-/
-- 提倡开展的领域。第一项取「志愿服务活动」这类主体或条件，第二项取「扶贫济困」这类对应事项。
def listedPair_66b8747fe55b_17 (scope item : String) : Bool :=
  (["志愿服务活动"] : List String).contains scope && (["扶贫济困", "帮老助残", "支教助学", "公共文化", "卫生健康", "拥军优属", "生态环境保护", "防灾减灾救灾", "赛会服务", "科技服务", "法律服务", "社区服务", "文明创建", "文明旅游"] : List String).contains item
theorem rule_66b8747fe55b_17 (s i : String) :
    listedPair_66b8747fe55b_17 s i = true ↔ s ∈ (["志愿服务活动"] : List String) ∧ i ∈ (["扶贫济困", "帮老助残", "支教助学", "公共文化", "卫生健康", "拥军优属", "生态环境保护", "防灾减灾救灾", "赛会服务", "科技服务", "法律服务", "社区服务", "文明创建", "文明旅游"] : List String) := by
  simp only [listedPair_66b8747fe55b_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_66b8747fe55b_17 "志愿服务活动" "扶贫济困" = true := by decide
example : listedPair_66b8747fe55b_17 "志愿服务活动" "文明旅游" = true := by decide
example : listedPair_66b8747fe55b_17 "志愿服务活动" "未列事项" = false := by decide
example : listedPair_66b8747fe55b_17 "未列对象" "文明旅游" = false := by decide

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第三十二条（节选）　发生暴发性、危险性林业有害生物灾害时，实行政府行政领导负责制，按照应急预案启动应急响应，建立临时指挥机构，组织专业除治队伍，采取紧急除治措施，协调解决经费保障、物资采购等重大问题。
公共服务的适用对象、机构任务与政策范围
-/
-- 发生相应林业灾害时的行政责任制度。第一项取「暴发性」这类主体或条件，第二项取「政府行政领导负责制」这类对应事项。
def listedPair_60c97001bf12_32 (scope item : String) : Bool :=
  (["暴发性", "危险性"] : List String).contains scope && (["政府行政领导负责制"] : List String).contains item
theorem rule_60c97001bf12_32 (s i : String) :
    listedPair_60c97001bf12_32 s i = true ↔ s ∈ (["暴发性", "危险性"] : List String) ∧ i ∈ (["政府行政领导负责制"] : List String) := by
  simp only [listedPair_60c97001bf12_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_60c97001bf12_32 "暴发性" "政府行政领导负责制" = true := by decide
example : listedPair_60c97001bf12_32 "危险性" "政府行政领导负责制" = true := by decide
example : listedPair_60c97001bf12_32 "暴发性" "未列事项" = false := by decide
example : listedPair_60c97001bf12_32 "未列对象" "政府行政领导负责制" = false := by decide

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第三条（节选）　法治宣传教育的对象是有接受教育能力的公民，重点对象是担任领导职务的国家工作人员和青少年。
公共服务的适用对象、机构任务与政策范围
-/
-- 重点教育对象，以有接受教育能力为前提。第一项取「担任领导职务的国家工作人员」这类主体或条件，第二项取「法治宣传教育」这类对应事项。
def listedPair_2c3c4f340eb3_3 (scope item : String) : Bool :=
  (["担任领导职务的国家工作人员", "青少年"] : List String).contains scope && (["法治宣传教育"] : List String).contains item
theorem rule_2c3c4f340eb3_3 (s i : String) :
    listedPair_2c3c4f340eb3_3 s i = true ↔ s ∈ (["担任领导职务的国家工作人员", "青少年"] : List String) ∧ i ∈ (["法治宣传教育"] : List String) := by
  simp only [listedPair_2c3c4f340eb3_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2c3c4f340eb3_3 "担任领导职务的国家工作人员" "法治宣传教育" = true := by decide
example : listedPair_2c3c4f340eb3_3 "青少年" "法治宣传教育" = true := by decide
example : listedPair_2c3c4f340eb3_3 "担任领导职务的国家工作人员" "未列事项" = false := by decide
example : listedPair_2c3c4f340eb3_3 "未列对象" "法治宣传教育" = false := by decide

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第四条（节选）　法治宣传教育的基本任务是：普及宪法和法律法规知识，宣传立法、执法、司法、守法等法治实践活动，弘扬社会主义法治精神，建设社会主义法治文化，推动全社会树立法治意识，推进科学立法、严格执法、公正司法、全民守法。
公共服务的适用对象、机构任务与政策范围
-/
-- 法治宣传教育任务中所列的实践领域。第一项取「法治实践活动」这类主体或条件，第二项取「立法」这类对应事项。
def listedPair_2c3c4f340eb3_4 (scope item : String) : Bool :=
  (["法治实践活动"] : List String).contains scope && (["立法", "执法", "司法", "守法"] : List String).contains item
theorem rule_2c3c4f340eb3_4 (s i : String) :
    listedPair_2c3c4f340eb3_4 s i = true ↔ s ∈ (["法治实践活动"] : List String) ∧ i ∈ (["立法", "执法", "司法", "守法"] : List String) := by
  simp only [listedPair_2c3c4f340eb3_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2c3c4f340eb3_4 "法治实践活动" "立法" = true := by decide
example : listedPair_2c3c4f340eb3_4 "法治实践活动" "守法" = true := by decide
example : listedPair_2c3c4f340eb3_4 "法治实践活动" "未列事项" = false := by decide
example : listedPair_2c3c4f340eb3_4 "未列对象" "守法" = false := by decide

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第四十八条（节选）　危险废物、医疗废物、工业固体废物、建筑垃圾、绿化作业垃圾、农业固体废物、林业生产废弃物的收集、运输和处置按照相关规定执行。
公共服务的适用对象、机构任务与政策范围
-/
-- 适用相关规定的废物及环节。第一项取「危险废物」这类主体或条件，第二项取「收集」这类对应事项。
def listedPair_10eb88f5813f_48 (scope item : String) : Bool :=
  (["危险废物", "医疗废物", "工业固体废物", "建筑垃圾", "绿化作业垃圾", "农业固体废物", "林业生产废弃物"] : List String).contains scope && (["收集", "运输", "处置"] : List String).contains item
theorem rule_10eb88f5813f_48 (s i : String) :
    listedPair_10eb88f5813f_48 s i = true ↔ s ∈ (["危险废物", "医疗废物", "工业固体废物", "建筑垃圾", "绿化作业垃圾", "农业固体废物", "林业生产废弃物"] : List String) ∧ i ∈ (["收集", "运输", "处置"] : List String) := by
  simp only [listedPair_10eb88f5813f_48, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_10eb88f5813f_48 "危险废物" "收集" = true := by decide
example : listedPair_10eb88f5813f_48 "林业生产废弃物" "处置" = true := by decide
example : listedPair_10eb88f5813f_48 "危险废物" "未列事项" = false := by decide
example : listedPair_10eb88f5813f_48 "未列对象" "处置" = false := by decide

/- 《安徽省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceb7a80ea4
原文节选
第八条（节选）　科协要在科学技术普及工作中发挥主力军的作用，组织科学技术工作者开展科学技术普及工作，弘扬科学精神，传播科学知识、科学思想和科学方法，倡导科学的生活方式，反对迷信，揭露和抵制伪科学、反科学行为。
公共服务的适用对象、机构任务与政策范围
-/
-- 组织科技工作者开展科普时传播的内容。第一项取「科协」这类主体或条件，第二项取「科学知识」这类对应事项。
def listedPair_ac090430a75e_8 (scope item : String) : Bool :=
  (["科协"] : List String).contains scope && (["科学知识", "科学思想"] : List String).contains item
theorem rule_ac090430a75e_8 (s i : String) :
    listedPair_ac090430a75e_8 s i = true ↔ s ∈ (["科协"] : List String) ∧ i ∈ (["科学知识", "科学思想"] : List String) := by
  simp only [listedPair_ac090430a75e_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ac090430a75e_8 "科协" "科学知识" = true := by decide
example : listedPair_ac090430a75e_8 "科协" "科学思想" = true := by decide
example : listedPair_ac090430a75e_8 "科协" "未列事项" = false := by decide
example : listedPair_ac090430a75e_8 "未列对象" "科学思想" = false := by decide

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第十一条（节选）　血防区村（居）民委员会，在政府的指导下，组织村（居）民开展血防工作。
公共服务的适用对象、机构任务与政策范围
-/
-- 血防区内在政府指导下的组织职责。第一项取「村（居）民委员会」这类主体或条件，第二项取「组织村（居）民」这类对应事项。
def listedPair_8719fa7cbd7e_11 (scope item : String) : Bool :=
  (["村（居）民委员会"] : List String).contains scope && (["组织村（居）民"] : List String).contains item
theorem rule_8719fa7cbd7e_11 (s i : String) :
    listedPair_8719fa7cbd7e_11 s i = true ↔ s ∈ (["村（居）民委员会"] : List String) ∧ i ∈ (["组织村（居）民"] : List String) := by
  simp only [listedPair_8719fa7cbd7e_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8719fa7cbd7e_11 "村（居）民委员会" "组织村（居）民" = true := by decide
example : listedPair_8719fa7cbd7e_11 "村（居）民委员会" "组织村（居）民" = true := by decide
example : listedPair_8719fa7cbd7e_11 "村（居）民委员会" "未列事项" = false := by decide
example : listedPair_8719fa7cbd7e_11 "未列对象" "组织村（居）民" = false := by decide

end LocalLaw.Supplement
