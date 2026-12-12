import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《《湖南省实施<中华人民共和国种子法>办法》》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df6bde4114de1
原文节选
第五条（节选）　县级以上人民政府可以采取贷款贴息、重大技术推广与服务补贴等多种方式对种子适度规模生产经营者予以支持。
主体许可行为
-/
def check_9e61bd5e16bb_5 : Rule := ⟨.may, none, some "县级以上人民政府", "采取贷款贴息、重大技术推广与服务补贴等多种方式对种子适度规模生产经营者予以支持"⟩
theorem rule_9e61bd5e16bb_5 (x : Request) :
    basis check_9e61bd5e16bb_5 x = .allowed ↔ established check_9e61bd5e16bb_5 x :=
  basis_iff check_9e61bd5e16bb_5 x
example : tests check_9e61bd5e16bb_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《《湖南省实施<中华人民共和国种子法>办法》》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df6bde4114de1
原文节选
第十六条（节选）　无统计资料的，可以参照当地当年同种作物的单位平均年产值乘以实际种植面积减去其实际收入计算；
条件许可行为
-/
def check_9e61bd5e16bb_16 : Rule := ⟨.may, some "无统计资料的", none, "参照当地当年同种作物的单位平均年产值乘以实际种植面积减去其实际收入计算"⟩
theorem rule_9e61bd5e16bb_16 (x : Request) :
    basis check_9e61bd5e16bb_16 x = .allowed ↔ established check_9e61bd5e16bb_16 x :=
  basis_iff check_9e61bd5e16bb_16 x
example : tests check_9e61bd5e16bb_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第十二条（节选）　乡镇人民代表大会可以制定讨论决定有关事项的具体办法。
主体许可行为
-/
def check_42ec4a660a56_12 : Rule := ⟨.may, none, some "乡镇人民代表大会", "制定讨论决定有关事项的具体办法"⟩
theorem rule_42ec4a660a56_12 (x : Request) :
    basis check_42ec4a660a56_12 x = .allowed ↔ established check_42ec4a660a56_12 x :=
  basis_iff check_42ec4a660a56_12 x
example : tests check_42ec4a660a56_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第十六条（节选）　乡镇人民代表大会举行会议时，可以邀请本行政区域的选区选出或者在本行政区域居住、工作的上级人民代表大会代表列席。
条件许可行为
-/
def check_42ec4a660a56_16 : Rule := ⟨.may, some "乡镇人民代表大会举行会议时", none, "邀请本行政区域的选区选出或者在本行政区域居住、工作的上级人民代表大会代表列席"⟩
theorem rule_42ec4a660a56_16 (x : Request) :
    basis check_42ec4a660a56_16 x = .allowed ↔ established check_42ec4a660a56_16 x :=
  basis_iff check_42ec4a660a56_16 x
example : tests check_42ec4a660a56_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第三十二条（节选）　受主席委托或者主席出缺时，可以召集和主持主席团会议。
条件许可行为
-/
def check_42ec4a660a56_32 : Rule := ⟨.may, some "受主席委托或者主席出缺时", none, "召集和主持主席团会议"⟩
theorem rule_42ec4a660a56_32 (x : Request) :
    basis check_42ec4a660a56_32 x = .allowed ↔ established check_42ec4a660a56_32 x :=
  basis_iff check_42ec4a660a56_32 x
example : tests check_42ec4a660a56_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第二十三条（节选）　提请人不能到会说明的，可以委托副职领导人说明。
条件许可行为
-/
def check_6b30b4b9e108_23 : Rule := ⟨.may, some "提请人不能到会说明的", none, "委托副职领导人说明"⟩
theorem rule_6b30b4b9e108_23 (x : Request) :
    basis check_6b30b4b9e108_23 x = .allowed ↔ established check_6b30b4b9e108_23 x :=
  basis_iff check_6b30b4b9e108_23 x
example : tests check_6b30b4b9e108_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第十四条（节选）　公民可以旁听常务委员会会议。
主体许可行为
-/
def check_6c4c3da238b9_14 : Rule := ⟨.may, none, some "公民", "旁听常务委员会会议"⟩
theorem rule_6c4c3da238b9_14 (x : Request) :
    basis check_6c4c3da238b9_14 x = .allowed ↔ established check_6c4c3da238b9_14 x :=
  basis_iff check_6c4c3da238b9_14 x
example : tests check_6c4c3da238b9_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第十九条（节选）　省人民政府可以委托其有关部门的主要负责人到会作说明。
主体许可行为
-/
def check_6c4c3da238b9_19 : Rule := ⟨.may, none, some "省人民政府", "委托其有关部门的主要负责人到会作说明"⟩
theorem rule_6c4c3da238b9_19 (x : Request) :
    basis check_6c4c3da238b9_19 x = .allowed ↔ established check_6c4c3da238b9_19 x :=
  basis_iff check_6c4c3da238b9_19 x
example : tests check_6c4c3da238b9_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第二十二条（节选）　常务委员会可以结合审议的议题对省人民政府、省监察委员会、省高级人民法院、省人民检察院的工作开展专题询问。
主体许可行为
-/
def check_6c4c3da238b9_22 : Rule := ⟨.may, none, some "常务委员会", "结合审议的议题对省人民政府、省监察委员会、省高级人民法院、省人民检察院的工作开展专题询问"⟩
theorem rule_6c4c3da238b9_22 (x : Request) :
    basis check_6c4c3da238b9_22 x = .allowed ↔ established check_6c4c3da238b9_22 x :=
  basis_iff check_6c4c3da238b9_22 x
example : tests check_6c4c3da238b9_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第二十五条（节选）　未发言或者有补充意见的，可以提供书面发言材料。
条件许可行为
-/
def check_6c4c3da238b9_25 : Rule := ⟨.may, some "未发言或者有补充意见的", none, "提供书面发言材料"⟩
theorem rule_6c4c3da238b9_25 (x : Request) :
    basis check_6c4c3da238b9_25 x = .allowed ↔ established check_6c4c3da238b9_25 x :=
  basis_iff check_6c4c3da238b9_25 x
example : tests check_6c4c3da238b9_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第三十四条（节选）　不同选举单位选出的代表可以酝酿、联合提出候选人。
主体许可行为
-/
def check_af71b7de1f3a_34 : Rule := ⟨.may, none, some "不同选举单位选出的代表", "酝酿、联合提出候选人"⟩
theorem rule_af71b7de1f3a_34 (x : Request) :
    basis check_af71b7de1f3a_34 x = .allowed ↔ established check_af71b7de1f3a_34 x :=
  basis_iff check_af71b7de1f3a_34 x
example : tests check_af71b7de1f3a_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第三十七条（节选）　各政党、各人民团体可以联合或者单独推荐代表候选人；
主体许可行为
-/
def check_af71b7de1f3a_37 : Rule := ⟨.may, none, some "各政党、各人民团体", "联合或者单独推荐代表候选人"⟩
theorem rule_af71b7de1f3a_37 (x : Request) :
    basis check_af71b7de1f3a_37 x = .allowed ↔ established check_af71b7de1f3a_37 x :=
  basis_iff check_af71b7de1f3a_37 x
example : tests check_af71b7de1f3a_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第五十条（节选）　调查委员会可以根据需要聘请有关专家和人员参加调查工作。
主体许可行为
-/
def check_af71b7de1f3a_50 : Rule := ⟨.may, none, some "调查委员会", "根据需要聘请有关专家和人员参加调查工作"⟩
theorem rule_af71b7de1f3a_50 (x : Request) :
    basis check_af71b7de1f3a_50 x = .allowed ↔ established check_af71b7de1f3a_50 x :=
  basis_iff check_af71b7de1f3a_50 x
example : tests check_af71b7de1f3a_50 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第五十五条（节选）　未发言或者有补充意见的，可以提供书面发言材料。
条件许可行为
-/
def check_af71b7de1f3a_55 : Rule := ⟨.may, some "未发言或者有补充意见的", none, "提供书面发言材料"⟩
theorem rule_af71b7de1f3a_55 (x : Request) :
    basis check_af71b7de1f3a_55 x = .allowed ↔ established check_af71b7de1f3a_55 x :=
  basis_iff check_af71b7de1f3a_55 x
example : tests check_af71b7de1f3a_55 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877065f34f3
原文节选
第十八条（节选）　当事人对行政机关作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_673dbdadd69f_18 : Rule := ⟨.may, some "当事人对行政机关作出的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_673dbdadd69f_18 (x : Request) :
    basis check_673dbdadd69f_18 x = .allowed ↔ established check_673dbdadd69f_18 x :=
  basis_iff check_673dbdadd69f_18 x
example : tests check_673dbdadd69f_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文节选
第二十条（节选）　协商不成的，可以依法申请仲裁或者向人民法院提起诉讼。
条件许可行为
-/
def check_45a90e957fdf_20 : Rule := ⟨.may, some "协商不成的", none, "依法申请仲裁或者向人民法院提起诉讼"⟩
theorem rule_45a90e957fdf_20 (x : Request) :
    basis check_45a90e957fdf_20 x = .allowed ↔ established check_45a90e957fdf_20 x :=
  basis_iff check_45a90e957fdf_20 x
example : tests check_45a90e957fdf_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第五条（节选）　劳动者劳动保障合法权益受到侵害的，可以向人力资源和社会保障部门投诉。
条件许可行为
-/
def check_869b89dc5a13_5 : Rule := ⟨.may, some "劳动者劳动保障合法权益受到侵害的", none, "向人力资源和社会保障部门投诉"⟩
theorem rule_869b89dc5a13_5 (x : Request) :
    basis check_869b89dc5a13_5 x = .allowed ↔ established check_869b89dc5a13_5 x :=
  basis_iff check_869b89dc5a13_5 x
example : tests check_869b89dc5a13_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第十五条（节选）　上级人力资源和社会保障部门可以查处下级人力资源和社会保障部门管辖的在本行政区域内有重大影响的案件；
主体许可行为
-/
def check_869b89dc5a13_15 : Rule := ⟨.may, none, some "上级人力资源和社会保障部门", "查处下级人力资源和社会保障部门管辖的在本行政区域内有重大影响的案件"⟩
theorem rule_869b89dc5a13_15 (x : Request) :
    basis check_869b89dc5a13_15 x = .allowed ↔ established check_869b89dc5a13_15 x :=
  basis_iff check_869b89dc5a13_15 x
example : tests check_869b89dc5a13_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第十五条（节选）　在发生重大或者特别重大灾害时，县级以上人民政府可以发动募捐人面向社会开展赈灾募捐。
条件许可行为
-/
def check_34028403cd11_15 : Rule := ⟨.may, some "在发生重大或者特别重大灾害时", some "县级以上人民政府", "发动募捐人面向社会开展赈灾募捐"⟩
theorem rule_34028403cd11_15 (x : Request) :
    basis check_34028403cd11_15 x = .allowed ↔ established check_34028403cd11_15 x :=
  basis_iff check_34028403cd11_15 x
example : tests check_34028403cd11_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第三十一条（节选）　捐赠人或者受益人对募捐财产使用情况有异议的，可以向募捐人核实；
条件许可行为
-/
def check_34028403cd11_31 : Rule := ⟨.may, some "捐赠人或者受益人对募捐财产使用情况有异议的", none, "向募捐人核实"⟩
theorem rule_34028403cd11_31 (x : Request) :
    basis check_34028403cd11_31 x = .allowed ↔ established check_34028403cd11_31 x :=
  basis_iff check_34028403cd11_31 x
example : tests check_34028403cd11_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第三十二条（节选）　任何单位、个人发现募捐行为或者募捐财产管理使用存在违法情形的，可以向当地人民政府民政部门或者其他有关部门举报。
条件许可行为
-/
def check_34028403cd11_32 : Rule := ⟨.may, some "任何单位、个人发现募捐行为或者募捐财产管理使用存在违法情形的", none, "向当地人民政府民政部门或者其他有关部门举报"⟩
theorem rule_34028403cd11_32 (x : Request) :
    basis check_34028403cd11_32 x = .allowed ↔ established check_34028403cd11_32 x :=
  basis_iff check_34028403cd11_32 x
example : tests check_34028403cd11_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第五十七条（节选）　在本级人民代表大会闭会期间，县级以上人民代表大会常务委员会可以决定撤销本级人民政府个别副职领导人员；
条件许可行为
-/
def check_937e2cef25da_57 : Rule := ⟨.may, some "在本级人民代表大会闭会期间", some "县级以上人民代表大会常务委员会", "决定撤销本级人民政府个别副职领导人员"⟩
theorem rule_937e2cef25da_57 (x : Request) :
    basis check_937e2cef25da_57 x = .allowed ↔ established check_937e2cef25da_57 x :=
  basis_iff check_937e2cef25da_57 x
example : tests check_937e2cef25da_57 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第三十七条（节选）　选民如果是文盲或者因残疾不能写选票的，可以委托其信任的人代写。
条件许可行为
-/
def check_27397d0c188a_37 : Rule := ⟨.may, some "选民如果是文盲或者因残疾不能写选票的", none, "委托其信任的人代写"⟩
theorem rule_27397d0c188a_37 (x : Request) :
    basis check_27397d0c188a_37 x = .allowed ↔ established check_27397d0c188a_37 x :=
  basis_iff check_27397d0c188a_37 x
example : tests check_27397d0c188a_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文节选
第十四条（节选）　商品经两次修理后仍不具备合格产品的使用性能的，消费者可以自主选择要求该商品经营者更换商品或者退货。
条件许可行为
-/
def check_4ca434741c2d_14 : Rule := ⟨.may, some "商品经两次修理后仍不具备合格产品的使用性能的", some "消费者", "自主选择要求该商品经营者更换商品或者退货"⟩
theorem rule_4ca434741c2d_14 (x : Request) :
    basis check_4ca434741c2d_14 x = .allowed ↔ established check_4ca434741c2d_14 x :=
  basis_iff check_4ca434741c2d_14 x
example : tests check_4ca434741c2d_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文节选
第十九条（节选）　当事人一方在规定期限内不履行仲裁决定的，另一方当事人可以申请人民法院执行。
条件许可行为
-/
def check_4ca434741c2d_19 : Rule := ⟨.may, some "当事人一方在规定期限内不履行仲裁决定的", some "另一方当事人", "申请人民法院执行"⟩
theorem rule_4ca434741c2d_19 (x : Request) :
    basis check_4ca434741c2d_19 x = .allowed ↔ established check_4ca434741c2d_19 x :=
  basis_iff check_4ca434741c2d_19 x
example : tests check_4ca434741c2d_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bef426d67c3
原文节选
第十六条（节选）　公共场所管理者可以采取设置噪声自动监测和显示设施等措施加强管理。
主体许可行为
-/
def check_6363cb16537e_16 : Rule := ⟨.may, none, some "公共场所管理者", "采取设置噪声自动监测和显示设施等措施加强管理"⟩
theorem rule_6363cb16537e_16 (x : Request) :
    basis check_6363cb16537e_16 x = .allowed ↔ established check_6363cb16537e_16 x :=
  basis_iff check_6363cb16537e_16 x
example : tests check_6363cb16537e_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第十七条（节选）　项目所在地乡镇人民政府、村民委员会、村民小组和村民可以对施工质量进行监督。
主体许可行为
-/
def check_1cfac0445d67_17 : Rule := ⟨.may, none, some "项目所在地乡镇人民政府、村民委员会、村民小组和村民", "对施工质量进行监督"⟩
theorem rule_1cfac0445d67_17 (x : Request) :
    basis check_1cfac0445d67_17 x = .allowed ↔ established check_1cfac0445d67_17 x :=
  basis_iff check_1cfac0445d67_17 x
example : tests check_1cfac0445d67_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第七条（节选）　任何单位和个人有权对违反土地管理法律、法规的行为向人民政府或者土地管理部门和其他有关机关举报或者控告。
主体权利行使
-/
def check_5139f0d95453_7 : Rule := ⟨.right, none, some "任何单位和个人", "对违反土地管理法律、法规的行为向人民政府或者土地管理部门和其他有关机关举报或者控告"⟩
theorem rule_5139f0d95453_7 (x : Request) :
    basis check_5139f0d95453_7 x = .entitled ↔ established check_5139f0d95453_7 x :=
  basis_iff check_5139f0d95453_7 x
example : tests check_5139f0d95453_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第十条（节选）　逾期不纠正的，上级土地管理部门可以直接予以查处。
条件许可行为
-/
def check_5139f0d95453_10 : Rule := ⟨.may, some "逾期不纠正的", some "上级土地管理部门", "直接予以查处"⟩
theorem rule_5139f0d95453_10 (x : Request) :
    basis check_5139f0d95453_10 x = .allowed ↔ established check_5139f0d95453_10 x :=
  basis_iff check_5139f0d95453_10 x
example : tests check_5139f0d95453_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第二十九条（节选）　参与旁听的公民可以向常务委员会法制工作委员会提出修改地方性法规案的意见和建议。
主体许可行为
-/
def check_fc8a9b27dd84_29 : Rule := ⟨.may, none, some "参与旁听的公民", "向常务委员会法制工作委员会提出修改地方性法规案的意见和建议"⟩
theorem rule_fc8a9b27dd84_29 (x : Request) :
    basis check_fc8a9b27dd84_29 x = .allowed ↔ established check_fc8a9b27dd84_29 x :=
  basis_iff check_fc8a9b27dd84_29 x
example : tests check_fc8a9b27dd84_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第五十九条（节选）　常务委员会法制工作委员会在法制委员会提出审议结果报告前，可以对法规草案进行立法中评估；
条件许可行为
-/
def check_fc8a9b27dd84_59 : Rule := ⟨.may, some "常务委员会法制工作委员会在法制委员会提出审议结果报告前", none, "对法规草案进行立法中评估"⟩
theorem rule_fc8a9b27dd84_59 (x : Request) :
    basis check_fc8a9b27dd84_59 x = .allowed ↔ established check_fc8a9b27dd84_59 x :=
  basis_iff check_fc8a9b27dd84_59 x
example : tests check_fc8a9b27dd84_59 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第五十条（节选）　公民、法人和其他组织有权对违反城市综合管理规定的行为进行投诉、举报。
主体权利行使
-/
def check_c80f74b9c063_50 : Rule := ⟨.right, none, some "公民、法人和其他组织", "对违反城市综合管理规定的行为进行投诉、举报"⟩
theorem rule_c80f74b9c063_50 (x : Request) :
    basis check_c80f74b9c063_50 x = .entitled ↔ established check_c80f74b9c063_50 x :=
  basis_iff check_c80f74b9c063_50 x
example : tests check_c80f74b9c063_50 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省城镇划拨土地使用权管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768909ba9008b0
原文节选
第九条（节选）　有偿使用原划拨土地使用权的，可以采取出让、租赁、作价出资或者入股的方式。
条件许可行为
-/
def check_76d5e200440f_9 : Rule := ⟨.may, some "有偿使用原划拨土地使用权的", none, "采取出让、租赁、作价出资或者入股的方式"⟩
theorem rule_76d5e200440f_9 (x : Request) :
    basis check_76d5e200440f_9 x = .allowed ↔ established check_76d5e200440f_9 x :=
  basis_iff check_76d5e200440f_9 x
example : tests check_76d5e200440f_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省城镇居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ea2cb3c8a7a40
原文节选
第十三条（节选）　县级以上人民政府消防救援机构可以依法将有关城镇居民住宅区消防安全行政执法事项委托镇人民政府、街道办事处实施。
主体许可行为
-/
def check_7d0b331d56b6_13 : Rule := ⟨.may, none, some "县级以上人民政府消防救援机构", "依法将有关城镇居民住宅区消防安全行政执法事项委托镇人民政府、街道办事处实施"⟩
theorem rule_7d0b331d56b6_13 (x : Request) :
    basis check_7d0b331d56b6_13 x = .allowed ↔ established check_7d0b331d56b6_13 x :=
  basis_iff check_7d0b331d56b6_13 x
example : tests check_7d0b331d56b6_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第二十八条（节选）　大气污染防治重点区域设区的市、自治州人民政府可以根据气象条件和大气环境质量状况确定本行政区域大气污染防治特护期。
主体许可行为
-/
def check_f247cf0f2efd_28 : Rule := ⟨.may, none, some "大气污染防治重点区域设区的市、自治州人民政府", "根据气象条件和大气环境质量状况确定本行政区域大气污染防治特护期"⟩
theorem rule_f247cf0f2efd_28 (x : Request) :
    basis check_f247cf0f2efd_28 x = .allowed ↔ established check_f247cf0f2efd_28 x :=
  basis_iff check_f247cf0f2efd_28 x
example : tests check_f247cf0f2efd_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第四十二条（节选）　任何单位或者个人有权通过12345市民服务热线、12350安全生产举报投诉电话及其网站、来信来访等形式举报安全生产违法行为和事故隐患。
主体权利行使
-/
def check_a33ab50857a3_42 : Rule := ⟨.right, none, some "任何单位或者个人", "通过12345市民服务热线、12350安全生产举报投诉电话及其网站、来信来访等形式举报安全生产违法行为和事故隐患"⟩
theorem rule_a33ab50857a3_42 (x : Request) :
    basis check_a33ab50857a3_42 x = .entitled ↔ established check_a33ab50857a3_42 x :=
  basis_iff check_a33ab50857a3_42 x
example : tests check_a33ab50857a3_42 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b16bcea13d49
原文节选
第六条（节选）　县级以上人民政府可以根据实际情况设立中小企业发展基金。
主体许可行为
-/
def check_9df1f1e7481e_6 : Rule := ⟨.may, none, some "县级以上人民政府", "根据实际情况设立中小企业发展基金"⟩
theorem rule_9df1f1e7481e_6 (x : Request) :
    basis check_9df1f1e7481e_6 x = .allowed ↔ established check_9df1f1e7481e_6 x :=
  basis_iff check_9df1f1e7481e_6 x
example : tests check_9df1f1e7481e_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b16bcea13d49
原文节选
第三十三条（节选）　设区的市级、县级人民政府可以根据实际情况委托第三方机构开展中小企业发展环境评估。
主体许可行为
-/
def check_9df1f1e7481e_33 : Rule := ⟨.may, none, some "设区的市级、县级人民政府", "根据实际情况委托第三方机构开展中小企业发展环境评估"⟩
theorem rule_9df1f1e7481e_33 (x : Request) :
    basis check_9df1f1e7481e_33 x = .allowed ↔ established check_9df1f1e7481e_33 x :=
  basis_iff check_9df1f1e7481e_33 x
example : tests check_9df1f1e7481e_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017688d923850828
原文节选
第二十二条（节选）　社会组织和企业可以按照政府采购有关规定或者通过接受委托等方式参与基层公共文化设施的运营。
主体许可行为
-/
def check_09ac27ab7732_22 : Rule := ⟨.may, none, some "社会组织和企业", "按照政府采购有关规定或者通过接受委托等方式参与基层公共文化设施的运营"⟩
theorem rule_09ac27ab7732_22 (x : Request) :
    basis check_09ac27ab7732_22 x = .allowed ↔ established check_09ac27ab7732_22 x :=
  basis_iff check_09ac27ab7732_22 x
example : tests check_09ac27ab7732_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第三十六条（节选）　对故意堵塞车道妨碍车辆正常通行的，公路管理机构可以将车辆强制停放至指定地点依法进行处理。
条件许可行为
-/
def check_34628f8b2e6d_36 : Rule := ⟨.may, some "对故意堵塞车道妨碍车辆正常通行的", some "公路管理机构", "将车辆强制停放至指定地点依法进行处理"⟩
theorem rule_34628f8b2e6d_36 (x : Request) :
    basis check_34628f8b2e6d_36 x = .allowed ↔ established check_34628f8b2e6d_36 x :=
  basis_iff check_34628f8b2e6d_36 x
example : tests check_34628f8b2e6d_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第十三条（节选）　台湾同胞投资种植、养殖业需要使用农村集体土地（含林地、水面）的，可以依法获得土地经营权。
条件许可行为
-/
def check_48b801e6f720_13 : Rule := ⟨.may, some "台湾同胞投资种植、养殖业需要使用农村集体土地（含林地、水面）的", none, "依法获得土地经营权"⟩
theorem rule_48b801e6f720_13 (x : Request) :
    basis check_48b801e6f720_13 x = .allowed ↔ established check_48b801e6f720_13 x :=
  basis_iff check_48b801e6f720_13 x
example : tests check_48b801e6f720_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第二十七条（节选）　台湾同胞投资者个人及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属乘坐直接入境航班至本省的，可以按照国家有关规定在机场办理台湾居民来往大陆通行证或者签注。
条件许可行为
-/
def check_48b801e6f720_27 : Rule := ⟨.may, some "台湾同胞投资者个人及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属乘坐直接入境航班至本省的", none, "按照国家有关规定在机场办理台湾居民来往大陆通行证或者签注"⟩
theorem rule_48b801e6f720_27 (x : Request) :
    basis check_48b801e6f720_27 x = .allowed ↔ established check_48b801e6f720_27 x :=
  basis_iff check_48b801e6f720_27 x
example : tests check_48b801e6f720_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第二十八条（节选）　台湾同胞投资者个人及其随行家属或者台湾同胞投资企业中的台湾同胞职工及其随行家属因参加经贸活动需要多次出入境的，可以按照国家有关规定向公安机关申请办理一定期限多次有效出入境手续。
条件许可行为
-/
def check_48b801e6f720_28 : Rule := ⟨.may, some "台湾同胞投资者个人及其随行家属或者台湾同胞投资企业中的台湾同胞职工及其随行家属因参加经贸活动需要多次出入境的", none, "按照国家有关规定向公安机关申请办理一定期限多次有效出入境手续"⟩
theorem rule_48b801e6f720_28 (x : Request) :
    basis check_48b801e6f720_28 x = .allowed ↔ established check_48b801e6f720_28 x :=
  basis_iff check_48b801e6f720_28 x
example : tests check_48b801e6f720_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第二十九条（节选）　台湾同胞投资企业或者投资者个人及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属的合法权益受到侵害或者发生民事纠纷时，可以通过协商、调解、行政复议、仲裁、诉讼等途径解决。
条件许可行为
-/
def check_48b801e6f720_29 : Rule := ⟨.may, some "台湾同胞投资企业或者投资者个人及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属的合法权益受到侵害或者发生民事纠纷时", none, "通过协商、调解、行政复议、仲裁、诉讼等途径解决"⟩
theorem rule_48b801e6f720_29 (x : Request) :
    basis check_48b801e6f720_29 x = .allowed ↔ established check_48b801e6f720_29 x :=
  basis_iff check_48b801e6f720_29 x
example : tests check_48b801e6f720_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第三十七条（节选）　农村集体经济组织可以委托土地储备机构承担集体经营性建设用地前期开发、管护等工作。
主体许可行为
-/
def check_291b9d3cfd4d_37 : Rule := ⟨.may, none, some "农村集体经济组织", "委托土地储备机构承担集体经营性建设用地前期开发、管护等工作"⟩
theorem rule_291b9d3cfd4d_37 (x : Request) :
    basis check_291b9d3cfd4d_37 x = .allowed ↔ established check_291b9d3cfd4d_37 x :=
  basis_iff check_291b9d3cfd4d_37 x
example : tests check_291b9d3cfd4d_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第四十四条（节选）　设区的市（自治州）、县（市、区）人民政府可以在标准范围内制定宅基地户的认定及具体使用标准。
主体许可行为
-/
def check_291b9d3cfd4d_44 : Rule := ⟨.may, none, some "设区的市（自治州）、县（市、区）人民政府", "在标准范围内制定宅基地户的认定及具体使用标准"⟩
theorem rule_291b9d3cfd4d_44 (x : Request) :
    basis check_291b9d3cfd4d_44 x = .allowed ↔ established check_291b9d3cfd4d_44 x :=
  basis_iff check_291b9d3cfd4d_44 x
example : tests check_291b9d3cfd4d_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第五条（节选）　旅游者合法权益受到损害时，可以依法要求赔偿或者投诉、起诉。
条件许可行为
-/
def check_bfc04408d493_5 : Rule := ⟨.may, some "旅游者合法权益受到损害时", none, "依法要求赔偿或者投诉、起诉"⟩
theorem rule_bfc04408d493_5 (x : Request) :
    basis check_bfc04408d493_5 x = .allowed ↔ established check_bfc04408d493_5 x :=
  basis_iff check_bfc04408d493_5 x
example : tests check_bfc04408d493_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第四条（节选）　对暂时不能落实委托照护的，可以向未成年人救助保护机构、儿童福利机构申请临时照护。
条件许可行为
-/
def check_b35fcc6b4aaa_4 : Rule := ⟨.may, some "对暂时不能落实委托照护的", none, "向未成年人救助保护机构、儿童福利机构申请临时照护"⟩
theorem rule_b35fcc6b4aaa_4 (x : Request) :
    basis check_b35fcc6b4aaa_4 x = .allowed ↔ established check_b35fcc6b4aaa_4 x :=
  basis_iff check_b35fcc6b4aaa_4 x
example : tests check_b35fcc6b4aaa_4 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第十五条（节选）　民办学校可以依法向金融机构申请贷款。
主体许可行为
-/
def check_72f84cd5052d_15 : Rule := ⟨.may, none, some "民办学校", "依法向金融机构申请贷款"⟩
theorem rule_72f84cd5052d_15 (x : Request) :
    basis check_72f84cd5052d_15 x = .allowed ↔ established check_72f84cd5052d_15 x :=
  basis_iff check_72f84cd5052d_15 x
example : tests check_72f84cd5052d_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第五十一条（节选）　相邻或者相近的单位可以联合建立专职消防队。
主体许可行为
-/
def check_043552042f00_51 : Rule := ⟨.may, none, some "相邻或者相近的单位", "联合建立专职消防队"⟩
theorem rule_043552042f00_51 (x : Request) :
    basis check_043552042f00_51 x = .allowed ↔ established check_043552042f00_51 x :=
  basis_iff check_043552042f00_51 x
example : tests check_043552042f00_51 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第六十八条（节选）　公安派出所履行本办法第十二条规定的职责时，可以决定消防法律、法规、规章规定的警告和五百元以下罚款的行政处罚。
条件许可行为
-/
def check_043552042f00_68 : Rule := ⟨.may, some "公安派出所履行本办法第十二条规定的职责时", none, "决定消防法律、法规、规章规定的警告和五百元以下罚款的行政处罚"⟩
theorem rule_043552042f00_68 (x : Request) :
    basis check_043552042f00_68 x = .allowed ↔ established check_043552042f00_68 x :=
  basis_iff check_043552042f00_68 x
example : tests check_043552042f00_68 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第十五条（节选）　公民无偿献血的，有关单位可以适当给予补贴。
条件许可行为
-/
def check_47a5c4ea0190_15 : Rule := ⟨.may, some "公民无偿献血的", some "有关单位", "适当给予补贴"⟩
theorem rule_47a5c4ea0190_15 (x : Request) :
    basis check_47a5c4ea0190_15 x = .allowed ↔ established check_47a5c4ea0190_15 x :=
  basis_iff check_47a5c4ea0190_15 x
example : tests check_47a5c4ea0190_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第二十八条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_fd41d37ee818_28 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_fd41d37ee818_28 (x : Request) :
    basis check_fd41d37ee818_28 x = .allowed ↔ established check_fd41d37ee818_28 x :=
  basis_iff check_fd41d37ee818_28 x
example : tests check_fd41d37ee818_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d4e325fa
原文节选
第十五条（节选）　参加和开展传承活动有困难的，可以申请县级以上人民政府予以支持。
条件许可行为
-/
def check_026da5afed9f_15 : Rule := ⟨.may, some "参加和开展传承活动有困难的", none, "申请县级以上人民政府予以支持"⟩
theorem rule_026da5afed9f_15 (x : Request) :
    basis check_026da5afed9f_15 x = .allowed ↔ established check_026da5afed9f_15 x :=
  basis_iff check_026da5afed9f_15 x
example : tests check_026da5afed9f_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第十七条（节选）　经多次教育和矫治无效的，可以按照预防未成年人犯罪法的有关规定送专门学校进行矫治。
条件许可行为
-/
def check_edab4d55ca21_17 : Rule := ⟨.may, some "经多次教育和矫治无效的", none, "按照预防未成年人犯罪法的有关规定送专门学校进行矫治"⟩
theorem rule_edab4d55ca21_17 (x : Request) :
    basis check_edab4d55ca21_17 x = .allowed ↔ established check_edab4d55ca21_17 x :=
  basis_iff check_edab4d55ca21_17 x
example : tests check_edab4d55ca21_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67a7e1d43ce
原文节选
第二十二条（节选）　高等学校可以通过转让知识产权及其他科学技术成果、为社会提供智力和技术服务、兴办产业等措施筹措办学经费。
主体许可行为
-/
def check_d743c0f69e36_22 : Rule := ⟨.may, none, some "高等学校", "通过转让知识产权及其他科学技术成果、为社会提供智力和技术服务、兴办产业等措施筹措办学经费"⟩
theorem rule_d743c0f69e36_22 (x : Request) :
    basis check_d743c0f69e36_22 x = .allowed ↔ established check_d743c0f69e36_22 x :=
  basis_iff check_d743c0f69e36_22 x
example : tests check_d743c0f69e36_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第二十七条（节选）　审计机关有权检查被审计单位运用计算机管理财政、财务收支的信息系统。
主体权利行使
-/
def check_eea4adf1c38c_27 : Rule := ⟨.right, none, some "审计机关", "检查被审计单位运用计算机管理财政、财务收支的信息系统"⟩
theorem rule_eea4adf1c38c_27 (x : Request) :
    basis check_eea4adf1c38c_27 x = .entitled ↔ established check_eea4adf1c38c_27 x :=
  basis_iff check_eea4adf1c38c_27 x
example : tests check_eea4adf1c38c_27 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第三十条（节选）　被审计单位和个人对审计机关作出的审计决定不服的，可以依法申请行政复议、提起行政诉讼。
条件许可行为
-/
def check_eea4adf1c38c_30 : Rule := ⟨.may, some "被审计单位和个人对审计机关作出的审计决定不服的", none, "依法申请行政复议、提起行政诉讼"⟩
theorem rule_eea4adf1c38c_30 (x : Request) :
    basis check_eea4adf1c38c_30 x = .allowed ↔ established check_eea4adf1c38c_30 x :=
  basis_iff check_eea4adf1c38c_30 x
example : tests check_eea4adf1c38c_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838826085062b5
原文节选
第十条（节选）　用人单位工会会员不足五十人的，可以配备工会劳动法律监督员。
条件许可行为
-/
def check_e849a244c811_10 : Rule := ⟨.may, some "用人单位工会会员不足五十人的", none, "配备工会劳动法律监督员"⟩
theorem rule_e849a244c811_10 (x : Request) :
    basis check_e849a244c811_10 x = .allowed ↔ established check_e849a244c811_10 x :=
  basis_iff check_e849a244c811_10 x
example : tests check_e849a244c811_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第十九条（节选）　建设项目业主可以将整个建设项目的勘察设计业务发包给一个勘察设计单位；
主体许可行为
-/
def check_3a45e4edce13_19 : Rule := ⟨.may, none, some "建设项目业主", "将整个建设项目的勘察设计业务发包给一个勘察设计单位"⟩
theorem rule_3a45e4edce13_19 (x : Request) :
    basis check_3a45e4edce13_19 x = .allowed ↔ established check_3a45e4edce13_19 x :=
  basis_iff check_3a45e4edce13_19 x
example : tests check_3a45e4edce13_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第三十二条（节选）　监理工程师及其他监理人员不履行监理职责或者不称职的，项目法人有权要求监理单位及时更换。
条件权利行使
-/
def check_abcd02e455d4_32 : Rule := ⟨.right, some "监理工程师及其他监理人员不履行监理职责或者不称职的", some "项目法人", "要求监理单位及时更换"⟩
theorem rule_abcd02e455d4_32 (x : Request) :
    basis check_abcd02e455d4_32 x = .entitled ↔ established check_abcd02e455d4_32 x :=
  basis_iff check_abcd02e455d4_32 x
example : tests check_abcd02e455d4_32 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第三十七条（节选）　当事人对行政机关作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_abcd02e455d4_37 : Rule := ⟨.may, some "当事人对行政机关作出的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_abcd02e455d4_37 (x : Request) :
    basis check_abcd02e455d4_37 x = .allowed ↔ established check_abcd02e455d4_37 x :=
  basis_iff check_abcd02e455d4_37 x
example : tests check_abcd02e455d4_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第三十四条（节选）　县级以上人民政府建设行政主管部门或者交通、水利等行政主管部门可以委托建设工程质量和安全生产监督机构（以下简称监督机构）对建设工程质量和安全生产具体实施监督。
主体许可行为
-/
def check_c7d028f60503_34 : Rule := ⟨.may, none, some "县级以上人民政府建设行政主管部门或者交通、水利等行政主管部门", "委托建设工程质量和安全生产监督机构（以下简称监督机构）对建设工程质量和安全生产具体实施监督"⟩
theorem rule_c7d028f60503_34 (x : Request) :
    basis check_c7d028f60503_34 x = .allowed ↔ established check_c7d028f60503_34 x :=
  basis_iff check_c7d028f60503_34 x
example : tests check_c7d028f60503_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第六条（节选）　个人有权依法查阅、更正、补充、删除或者复制转移其个人信息。
主体权利行使
-/
def check_466adab482f1_6 : Rule := ⟨.right, none, some "个人", "依法查阅、更正、补充、删除或者复制转移其个人信息"⟩
theorem rule_466adab482f1_6 (x : Request) :
    basis check_466adab482f1_6 x = .entitled ↔ established check_466adab482f1_6 x :=
  basis_iff check_466adab482f1_6 x
example : tests check_466adab482f1_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第二十九条（节选）　省文物行政部门可以调拨本行政区域内国有文物收藏单位馆藏文物。
主体许可行为
-/
def check_62f449e0197c_29 : Rule := ⟨.may, none, some "省文物行政部门", "调拨本行政区域内国有文物收藏单位馆藏文物"⟩
theorem rule_62f449e0197c_29 (x : Request) :
    basis check_62f449e0197c_29 x = .allowed ↔ established check_62f449e0197c_29 x :=
  basis_iff check_62f449e0197c_29 x
example : tests check_62f449e0197c_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文节选
第十条（节选）　从事新型墙体材料研究成果转化活动的，可以按照国家有关规定享受税收优惠政策。
条件许可行为
-/
def check_3c67da2c6372_10 : Rule := ⟨.may, some "从事新型墙体材料研究成果转化活动的", none, "按照国家有关规定享受税收优惠政策"⟩
theorem rule_3c67da2c6372_10 (x : Request) :
    basis check_3c67da2c6372_10 x = .allowed ↔ established check_3c67da2c6372_10 x :=
  basis_iff check_3c67da2c6372_10 x
example : tests check_3c67da2c6372_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文节选
第十二条（节选）　生产的墙体材料产品经法定质量检验机构检验合格、并经墙体材料改革管理机构认定符合国家公布的新型墙体材料目录及生产规模的，可以按照国家有关规定享受税收优惠政策。
条件许可行为
-/
def check_3c67da2c6372_12 : Rule := ⟨.may, some "生产的墙体材料产品经法定质量检验机构检验合格、并经墙体材料改革管理机构认定符合国家公布的新型墙体材料目录及生产规模的", none, "按照国家有关规定享受税收优惠政策"⟩
theorem rule_3c67da2c6372_12 (x : Request) :
    basis check_3c67da2c6372_12 x = .allowed ↔ established check_3c67da2c6372_12 x :=
  basis_iff check_3c67da2c6372_12 x
example : tests check_3c67da2c6372_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文节选
第二十条（节选）　林产品购买者发现所购林产品有质量安全问题时，可以向县级以上人民政府林业行政主管部门或者其他相关部门投诉。
条件许可行为
-/
def check_476285bee129_20 : Rule := ⟨.may, some "林产品购买者发现所购林产品有质量安全问题时", none, "向县级以上人民政府林业行政主管部门或者其他相关部门投诉"⟩
theorem rule_476285bee129_20 (x : Request) :
    basis check_476285bee129_20 x = .allowed ↔ established check_476285bee129_20 x :=
  basis_iff check_476285bee129_20 x
example : tests check_476285bee129_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第二十三条（节选）　经档案主管部门或者其他具备电子档案管理评估能力的机构进行评估达到国家相关要求的，可以仅以电子形式归档和管理。
条件许可行为
-/
def check_8a4430e6e9e7_23 : Rule := ⟨.may, some "经档案主管部门或者其他具备电子档案管理评估能力的机构进行评估达到国家相关要求的", none, "仅以电子形式归档和管理"⟩
theorem rule_8a4430e6e9e7_23 (x : Request) :
    basis check_8a4430e6e9e7_23 x = .allowed ↔ established check_8a4430e6e9e7_23 x :=
  basis_iff check_8a4430e6e9e7_23 x
example : tests check_8a4430e6e9e7_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文节选
第十一条（节选）　县级以上人民政府可以按照流域或者区域明确水利工程管理单位统一管理流域或者区域内水利工程。
主体许可行为
-/
def check_d4af416641b6_11 : Rule := ⟨.may, none, some "县级以上人民政府", "按照流域或者区域明确水利工程管理单位统一管理流域或者区域内水利工程"⟩
theorem rule_d4af416641b6_11 (x : Request) :
    basis check_d4af416641b6_11 x = .allowed ↔ established check_d4af416641b6_11 x :=
  basis_iff check_d4af416641b6_11 x
example : tests check_d4af416641b6_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第二十九条（节选）　县级以上人民政府水行政主管部门可以委托具备水利工程建设监理相应资质的监理单位对河道采砂活动实施监督管理。
主体许可行为
-/
def check_21f949f58c39_29 : Rule := ⟨.may, none, some "县级以上人民政府水行政主管部门", "委托具备水利工程建设监理相应资质的监理单位对河道采砂活动实施监督管理"⟩
theorem rule_21f949f58c39_29 (x : Request) :
    basis check_21f949f58c39_29 x = .allowed ↔ established check_21f949f58c39_29 x :=
  basis_iff check_21f949f58c39_29 x
example : tests check_21f949f58c39_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文节选
第二十一条（节选）　县级以上人民政府交通运输主管部门和公安机关交通管理部门可以在公路或者公路出入口、车辆停放场所对货运车辆避站绕行、短途驳载等行为开展流动联合执法。
主体许可行为
-/
def check_58d2dc9e7847_21 : Rule := ⟨.may, none, some "县级以上人民政府交通运输主管部门和公安机关交通管理部门", "在公路或者公路出入口、车辆停放场所对货运车辆避站绕行、短途驳载等行为开展流动联合执法"⟩
theorem rule_58d2dc9e7847_21 (x : Request) :
    basis check_58d2dc9e7847_21 x = .allowed ↔ established check_58d2dc9e7847_21 x :=
  basis_iff check_58d2dc9e7847_21 x
example : tests check_58d2dc9e7847_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第十五条（节选）　消费者有权对商品或者服务的质量、价格、计量、服务态度等提出意见、建议；
主体权利行使
-/
def check_9719d3949c56_15 : Rule := ⟨.right, none, some "消费者", "对商品或者服务的质量、价格、计量、服务态度等提出意见、建议"⟩
theorem rule_9719d3949c56_15 (x : Request) :
    basis check_9719d3949c56_15 x = .entitled ↔ established check_9719d3949c56_15 x :=
  basis_iff check_9719d3949c56_15 x
example : tests check_9719d3949c56_15 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第三十三条（节选）　磋商未达成一致的，可以向人民法院提起诉讼。
条件许可行为
-/
def check_120c656d809b_33 : Rule := ⟨.may, some "磋商未达成一致的", none, "向人民法院提起诉讼"⟩
theorem rule_120c656d809b_33 (x : Request) :
    basis check_120c656d809b_33 x = .allowed ↔ established check_120c656d809b_33 x :=
  basis_iff check_120c656d809b_33 x
example : tests check_120c656d809b_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文节选
第二十六条（节选）　管道燃气供用气当事人发生计量争议时，可以书面申请市场监督管理部门对计量表具进行检定。
条件许可行为
-/
def check_f34796336f02_26 : Rule := ⟨.may, some "管道燃气供用气当事人发生计量争议时", none, "书面申请市场监督管理部门对计量表具进行检定"⟩
theorem rule_f34796336f02_26 (x : Request) :
    basis check_f34796336f02_26 x = .allowed ↔ established check_f34796336f02_26 x :=
  basis_iff check_f34796336f02_26 x
example : tests check_f34796336f02_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f2640fb54c6a
原文节选
第十七条（节选）　情节严重的，可以建议有关部门或者报告同级人民政府对主管领导和直接责任人员给予行政处分。
条件许可行为
-/
def check_e37cac71110d_17 : Rule := ⟨.may, some "情节严重的", none, "建议有关部门或者报告同级人民政府对主管领导和直接责任人员给予行政处分"⟩
theorem rule_e37cac71110d_17 (x : Request) :
    basis check_e37cac71110d_17 x = .allowed ↔ established check_e37cac71110d_17 x :=
  basis_iff check_e37cac71110d_17 x
example : tests check_e37cac71110d_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f2640fb54c6a
原文节选
第二十三条（节选）　当事人对有关行政机关作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_e37cac71110d_23 : Rule := ⟨.may, some "当事人对有关行政机关作出的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_e37cac71110d_23 (x : Request) :
    basis check_e37cac71110d_23 x = .allowed ↔ established check_e37cac71110d_23 x :=
  basis_iff check_e37cac71110d_23 x
example : tests check_e37cac71110d_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省现场救护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b14762893c0b
原文节选
第十七条（节选）　救助人、受助人及其近亲属或者有关单位可以按照规定为救助人申报好人、道德模范等荣誉称号或者见义勇为行为。
主体许可行为
-/
def check_8d908d3a1c8b_17 : Rule := ⟨.may, none, some "救助人、受助人及其近亲属或者有关单位", "按照规定为救助人申报好人、道德模范等荣誉称号或者见义勇为行为"⟩
theorem rule_8d908d3a1c8b_17 (x : Request) :
    basis check_8d908d3a1c8b_17 x = .allowed ↔ established check_8d908d3a1c8b_17 x :=
  basis_iff check_8d908d3a1c8b_17 x
example : tests check_8d908d3a1c8b_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191300be672609e
原文节选
第九条（节选）　县级以上人民政府可以对向边远和交通不便的农村地区配送生猪产品的生猪屠宰场所或者其他生猪产品经营者给予适当补贴。
主体许可行为
-/
def check_05bbd60d7081_9 : Rule := ⟨.may, none, some "县级以上人民政府", "对向边远和交通不便的农村地区配送生猪产品的生猪屠宰场所或者其他生猪产品经营者给予适当补贴"⟩
theorem rule_05bbd60d7081_9 (x : Request) :
    basis check_05bbd60d7081_9 x = .allowed ↔ established check_05bbd60d7081_9 x :=
  basis_iff check_05bbd60d7081_9 x
example : tests check_05bbd60d7081_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第三十二条（节选）　地质矿产主管部门可以在主要矿区出口处对运出的矿产品进行检查。
主体许可行为
-/
def check_f909db27834b_32 : Rule := ⟨.may, none, some "地质矿产主管部门", "在主要矿区出口处对运出的矿产品进行检查"⟩
theorem rule_f909db27834b_32 (x : Request) :
    basis check_f909db27834b_32 x = .allowed ↔ established check_f909db27834b_32 x :=
  basis_iff check_f909db27834b_32 x
example : tests check_f909db27834b_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第二十九条（节选）　信用主体被列入严重失信主体名单或者被采取惩戒措施的，有权进行陈述和申辩。
条件权利行使
-/
def check_891491d45673_29 : Rule := ⟨.right, some "信用主体被列入严重失信主体名单或者被采取惩戒措施的", none, "进行陈述和申辩"⟩
theorem rule_891491d45673_29 (x : Request) :
    basis check_891491d45673_29 x = .entitled ↔ established check_891491d45673_29 x :=
  basis_iff check_891491d45673_29 x
example : tests check_891491d45673_29 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第八条（节选）　有条件的单位可以设置社会治安综合治理归口管理部门。
主体许可行为
-/
def check_786122e6c2d3_8 : Rule := ⟨.may, none, some "有条件的单位", "设置社会治安综合治理归口管理部门"⟩
theorem rule_786122e6c2d3_8 (x : Request) :
    basis check_786122e6c2d3_8 x = .allowed ↔ established check_786122e6c2d3_8 x :=
  basis_iff check_786122e6c2d3_8 x
example : tests check_786122e6c2d3_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第二十九条（节选）　上级社会治安综合治理主管部门可以改变下级社会治安综合治理主管部门不适当的决定。
主体许可行为
-/
def check_786122e6c2d3_29 : Rule := ⟨.may, none, some "上级社会治安综合治理主管部门", "改变下级社会治安综合治理主管部门不适当的决定"⟩
theorem rule_786122e6c2d3_29 (x : Request) :
    basis check_786122e6c2d3_29 x = .allowed ↔ established check_786122e6c2d3_29 x :=
  basis_iff check_786122e6c2d3_29 x
example : tests check_786122e6c2d3_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省社区养老服务设施配建若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ce483aad2ec7
原文节选
第五条（节选）　县级以上人民政府可以采取给予补贴等方式支持既有多层住宅以及社区养老服务设施加装电梯。
主体许可行为
-/
def check_996f82d39fbe_5 : Rule := ⟨.may, none, some "县级以上人民政府", "采取给予补贴等方式支持既有多层住宅以及社区养老服务设施加装电梯"⟩
theorem rule_996f82d39fbe_5 (x : Request) :
    basis check_996f82d39fbe_5 x = .allowed ↔ established check_996f82d39fbe_5 x :=
  basis_iff check_996f82d39fbe_5 x
example : tests check_996f82d39fbe_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省社区治理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8346aab170f
原文节选
第十五条（节选）　有条件的，可以面向社区开放教育、文化、体育等资源。
条件许可行为
-/
def check_e4aae208fec7_15 : Rule := ⟨.may, some "有条件的", none, "面向社区开放教育、文化、体育等资源"⟩
theorem rule_e4aae208fec7_15 (x : Request) :
    basis check_e4aae208fec7_15 x = .allowed ↔ established check_e4aae208fec7_15 x :=
  basis_iff check_e4aae208fec7_15 x
example : tests check_e4aae208fec7_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7b324ee0
原文节选
第五条（节选）　有条件的乡镇、街道和企业事业单位可以建立科协基层组织。
主体许可行为
-/
def check_fd3023166bb4_5 : Rule := ⟨.may, none, some "有条件的乡镇、街道和企业事业单位", "建立科协基层组织"⟩
theorem rule_fd3023166bb4_5 (x : Request) :
    basis check_fd3023166bb4_5 x = .allowed ↔ established check_fd3023166bb4_5 x :=
  basis_iff check_fd3023166bb4_5 x
example : tests check_fd3023166bb4_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第三十九条（节选）　国有企业可以按照国家和省有关规定将承担财政性资金投入的科研项目提取的间接费用全部用于绩效支出；
主体许可行为
-/
def check_93489db5f353_39 : Rule := ⟨.may, none, some "国有企业", "按照国家和省有关规定将承担财政性资金投入的科研项目提取的间接费用全部用于绩效支出"⟩
theorem rule_93489db5f353_39 (x : Request) :
    basis check_93489db5f353_39 x = .allowed ↔ established check_93489db5f353_39 x :=
  basis_iff check_93489db5f353_39 x
example : tests check_93489db5f353_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019adcd4fef018e9
原文节选
第十二条（节选）　县级以上人民政府及其有关部门可以对申报建立统计调查关系的对象给予鼓励、支持和服务。
主体许可行为
-/
def check_e7735d7e2f8d_12 : Rule := ⟨.may, none, some "县级以上人民政府及其有关部门", "对申报建立统计调查关系的对象给予鼓励、支持和服务"⟩
theorem rule_e7735d7e2f8d_12 (x : Request) :
    basis check_e7735d7e2f8d_12 x = .allowed ↔ established check_e7735d7e2f8d_12 x :=
  basis_iff check_e7735d7e2f8d_12 x
example : tests check_e7735d7e2f8d_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第四十条（节选）　非开放类公共数据依法进行脱密、脱敏处理或者相关权利人同意开放的，可以列入无条件开放类或者有条件开放类。
条件许可行为
-/
def check_b68416f482f4_40 : Rule := ⟨.may, some "非开放类公共数据依法进行脱密、脱敏处理或者相关权利人同意开放的", none, "列入无条件开放类或者有条件开放类"⟩
theorem rule_b68416f482f4_40 (x : Request) :
    basis check_b68416f482f4_40 x = .allowed ↔ established check_b68416f482f4_40 x :=
  basis_iff check_b68416f482f4_40 x
example : tests check_b68416f482f4_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193a9389ca340c1
原文节选
第二十条（节选）　职业学校可以采取直接考核等方式招聘技能大师、劳动模范、能工巧匠、非物质文化遗产代表性传承人等高技能人才。
主体许可行为
-/
def check_387dd6040a52_20 : Rule := ⟨.may, none, some "职业学校", "采取直接考核等方式招聘技能大师、劳动模范、能工巧匠、非物质文化遗产代表性传承人等高技能人才"⟩
theorem rule_387dd6040a52_20 (x : Request) :
    basis check_387dd6040a52_20 x = .allowed ↔ established check_387dd6040a52_20 x :=
  basis_iff check_387dd6040a52_20 x
example : tests check_387dd6040a52_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第二十九条（节选）　对拒缴违法所得的，市场监督行政管理部门可以通知财政行政管理部门抵减其预算内拨款。
条件许可行为
-/
def check_0e36a742b807_29 : Rule := ⟨.may, some "对拒缴违法所得的", some "市场监督行政管理部门", "通知财政行政管理部门抵减其预算内拨款"⟩
theorem rule_0e36a742b807_29 (x : Request) :
    basis check_0e36a742b807_29 x = .allowed ↔ established check_0e36a742b807_29 x :=
  basis_iff check_0e36a742b807_29 x
example : tests check_0e36a742b807_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第二十四条（节选）　公民、法人或者其他组织对行政执法机关的具体行政行为的法定期限内不申请行政复议、不提起行政诉讼又不履行的，行政执法机关可以申请人民法院强制执行或者依法强制执行。
条件许可行为
-/
def check_012111d661a3_24 : Rule := ⟨.may, some "公民、法人或者其他组织对行政执法机关的具体行政行为的法定期限内不申请行政复议、不提起行政诉讼又不履行的", some "行政执法机关", "申请人民法院强制执行或者依法强制执行"⟩
theorem rule_012111d661a3_24 (x : Request) :
    basis check_012111d661a3_24 x = .allowed ↔ established check_012111d661a3_24 x :=
  basis_iff check_012111d661a3_24 x
example : tests check_012111d661a3_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第三十二条（节选）　本级人民政府或者有关主管部门可以对有关责任人员给予行政处分。
主体许可行为
-/
def check_012111d661a3_32 : Rule := ⟨.may, none, some "本级人民政府或者有关主管部门", "对有关责任人员给予行政处分"⟩
theorem rule_012111d661a3_32 (x : Request) :
    basis check_012111d661a3_32 x = .allowed ↔ established check_012111d661a3_32 x :=
  basis_iff check_012111d661a3_32 x
example : tests check_012111d661a3_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c0a9eb25aed
原文节选
第十九条（节选）　行政执法监督机构可以将行政执法监督工作中发现的普遍性或者典型性问题予以通报。
主体许可行为
-/
def check_2212b37bff8f_19 : Rule := ⟨.may, none, some "行政执法监督机构", "将行政执法监督工作中发现的普遍性或者典型性问题予以通报"⟩
theorem rule_2212b37bff8f_19 (x : Request) :
    basis check_2212b37bff8f_19 x = .allowed ↔ established check_2212b37bff8f_19 x :=
  basis_iff check_2212b37bff8f_19 x
example : tests check_2212b37bff8f_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c0a9eb25aed
原文节选
第二十二条（节选）　公民、法人或者其他组织认为行政执法机关的行政执法工作存在问题的，可以向有关行政执法监督机构反映。
条件许可行为
-/
def check_2212b37bff8f_22 : Rule := ⟨.may, some "公民、法人或者其他组织认为行政执法机关的行政执法工作存在问题的", none, "向有关行政执法监督机构反映"⟩
theorem rule_2212b37bff8f_22 (x : Request) :
    basis check_2212b37bff8f_22 x = .allowed ↔ established check_2212b37bff8f_22 x :=
  basis_iff check_2212b37bff8f_22 x
example : tests check_2212b37bff8f_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第六条（节选）　任何单位和个人可以向见义勇为行为发生地的县级综治机构举荐见义勇为行为。
主体许可行为
-/
def check_8e02ce192b2c_6 : Rule := ⟨.may, none, some "任何单位和个人", "向见义勇为行为发生地的县级综治机构举荐见义勇为行为"⟩
theorem rule_8e02ce192b2c_6 (x : Request) :
    basis check_8e02ce192b2c_6 x = .allowed ↔ established check_8e02ce192b2c_6 x :=
  basis_iff check_8e02ce192b2c_6 x
example : tests check_8e02ce192b2c_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe3e58f5e61
原文节选
第二十一条（节选）　拒不停止、改正的，可以依法暂停财政拨款或者停止拨付与违法行为直接有关的款项；
条件许可行为
-/
def check_08176057a61a_21 : Rule := ⟨.may, some "拒不停止、改正的", none, "依法暂停财政拨款或者停止拨付与违法行为直接有关的款项"⟩
theorem rule_08176057a61a_21 (x : Request) :
    basis check_08176057a61a_21 x = .allowed ↔ established check_08176057a61a_21 x :=
  basis_iff check_08176057a61a_21 x
example : tests check_08176057a61a_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省重污染天气防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391f58935b58
原文节选
第二条（节选）　其他县（市、区）人民政府可以根据重污染天气防治需要及时组织开展大气污染成因分析。
主体许可行为
-/
def check_e31c24a35baf_2 : Rule := ⟨.may, none, some "其他县（市、区）人民政府", "根据重污染天气防治需要及时组织开展大气污染成因分析"⟩
theorem rule_e31c24a35baf_2 (x : Request) :
    basis check_e31c24a35baf_2 x = .allowed ↔ established check_e31c24a35baf_2 x :=
  basis_iff check_e31c24a35baf_2 x
example : tests check_e31c24a35baf_2 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第二十八条（节选）　当事人对行政处罚决定不服的，可以依照行政复议法和行政诉讼法申请复议或者提起行政诉讼。
条件许可行为
-/
def check_34c58cabc6c3_28 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依照行政复议法和行政诉讼法申请复议或者提起行政诉讼"⟩
theorem rule_34c58cabc6c3_28 (x : Request) :
    basis check_34c58cabc6c3_28 x = .allowed ↔ established check_34c58cabc6c3_28 x :=
  basis_iff check_34c58cabc6c3_28 x
example : tests check_34c58cabc6c3_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第十七条（节选）　国内外高等院校、研究开发机构、跨国公司可以在自创区设立符合产业发展方向的国际性或者区域性研究开发机构、技术转移机构。
主体许可行为
-/
def check_92f6502760a3_17 : Rule := ⟨.may, none, some "国内外高等院校、研究开发机构、跨国公司", "在自创区设立符合产业发展方向的国际性或者区域性研究开发机构、技术转移机构"⟩
theorem rule_92f6502760a3_17 (x : Request) :
    basis check_92f6502760a3_17 x = .allowed ↔ established check_92f6502760a3_17 x :=
  basis_iff check_92f6502760a3_17 x
example : tests check_92f6502760a3_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第二十一条（节选）　自创区内的高等院校、研究开发机构可以自主公开招聘高层次人才和具有创新实践成果的科研人员。
主体许可行为
-/
def check_92f6502760a3_21 : Rule := ⟨.may, none, some "自创区内的高等院校、研究开发机构", "自主公开招聘高层次人才和具有创新实践成果的科研人员"⟩
theorem rule_92f6502760a3_21 (x : Request) :
    basis check_92f6502760a3_21 x = .allowed ↔ established check_92f6502760a3_21 x :=
  basis_iff check_92f6502760a3_21 x
example : tests check_92f6502760a3_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第二十二条（节选）　因污染绿心环境、破坏绿心生态等致使国家利益或者社会公共利益受到侵害的，人民检察院可以提出检察建议或者提起公益诉讼。
条件许可行为
-/
def check_a82c2c0dc2e1_22 : Rule := ⟨.may, some "因污染绿心环境、破坏绿心生态等致使国家利益或者社会公共利益受到侵害的", some "人民检察院", "提出检察建议或者提起公益诉讼"⟩
theorem rule_a82c2c0dc2e1_22 (x : Request) :
    basis check_a82c2c0dc2e1_22 x = .allowed ↔ established check_a82c2c0dc2e1_22 x :=
  basis_iff check_a82c2c0dc2e1_22 x
example : tests check_a82c2c0dc2e1_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第十三条（节选）　执收单位可以根据法律、法规、规章、国务院和省人民政府及其财政部门的规定委托征收。
主体许可行为
-/
def check_a3755dbfc8d0_13 : Rule := ⟨.may, none, some "执收单位", "根据法律、法规、规章、国务院和省人民政府及其财政部门的规定委托征收"⟩
theorem rule_a3755dbfc8d0_13 (x : Request) :
    basis check_a3755dbfc8d0_13 x = .allowed ↔ established check_a3755dbfc8d0_13 x :=
  basis_iff check_a3755dbfc8d0_13 x
example : tests check_a3755dbfc8d0_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第十七条（节选）　对违法违规设立非税收入项目、扩大征收范围、提高征收标准的，缴纳义务人有权拒绝缴纳。
条件权利行使
-/
def check_a3755dbfc8d0_17 : Rule := ⟨.right, some "对违法违规设立非税收入项目、扩大征收范围、提高征收标准的", some "缴纳义务人", "拒绝缴纳"⟩
theorem rule_a3755dbfc8d0_17 (x : Request) :
    basis check_a3755dbfc8d0_17 x = .entitled ↔ established check_a3755dbfc8d0_17 x :=
  basis_iff check_a3755dbfc8d0_17 x
example : tests check_a3755dbfc8d0_17 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第八条（节选）　县级以上人民代表大会及其常务委员会可以通过听取和审议政府专项工作报告、执法检查、专题审议、专题询问、质询、特定问题调查等方式开展预算审查监督。
主体许可行为
-/
def check_7f6c61f49d03_8 : Rule := ⟨.may, none, some "县级以上人民代表大会及其常务委员会", "通过听取和审议政府专项工作报告、执法检查、专题审议、专题询问、质询、特定问题调查等方式开展预算审查监督"⟩
theorem rule_7f6c61f49d03_8 (x : Request) :
    basis check_7f6c61f49d03_8 x = .allowed ↔ established check_7f6c61f49d03_8 x :=
  basis_iff check_7f6c61f49d03_8 x
example : tests check_7f6c61f49d03_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第三十九条（节选）　县级以上人民代表大会常务委员会听取和审议审计查出问题整改情况报告后，可以对跟踪监督存在突出问题的整改责任部门、单位的整改情况进行满意度测评。
条件许可行为
-/
def check_7f6c61f49d03_39 : Rule := ⟨.may, some "县级以上人民代表大会常务委员会听取和审议审计查出问题整改情况报告后", none, "对跟踪监督存在突出问题的整改责任部门、单位的整改情况进行满意度测评"⟩
theorem rule_7f6c61f49d03_39 (x : Request) :
    basis check_7f6c61f49d03_39 x = .allowed ↔ established check_7f6c61f49d03_39 x :=
  basis_iff check_7f6c61f49d03_39 x
example : tests check_7f6c61f49d03_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
