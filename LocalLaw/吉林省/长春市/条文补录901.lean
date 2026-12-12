import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文节选
第二十条（节选）　当事人可以请求市专利管理部门对专利侵权纠纷进行调解和处理。
主体许可行为
-/
def check_d78400280e99_20 : Rule := ⟨.may, none, some "当事人", "请求市专利管理部门对专利侵权纠纷进行调解和处理"⟩
theorem rule_d78400280e99_20 (x : Request) :
    basis check_d78400280e99_20 x = .allowed ↔ established check_d78400280e99_20 x :=
  basis_iff check_d78400280e99_20 x
example : tests check_d78400280e99_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第二十五条（节选）　主任委员因故不能出席会议的，可以委托副主任委员主持。
条件许可行为
-/
def check_0aaffe2a5415_25 : Rule := ⟨.may, some "主任委员因故不能出席会议的", none, "委托副主任委员主持"⟩
theorem rule_0aaffe2a5415_25 (x : Request) :
    basis check_0aaffe2a5415_25 x = .allowed ↔ established check_0aaffe2a5415_25 x :=
  basis_iff check_0aaffe2a5415_25 x
example : tests check_0aaffe2a5415_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第二十九条（节选）　专门委员会举行会议时，可以邀请市人民代表大会代表、有关专门委员会和常务委员会有关工作机构、办事机构负责人列席会议；
条件许可行为
-/
def check_0aaffe2a5415_29 : Rule := ⟨.may, some "专门委员会举行会议时", none, "邀请市人民代表大会代表、有关专门委员会和常务委员会有关工作机构、办事机构负责人列席会议"⟩
theorem rule_0aaffe2a5415_29 (x : Request) :
    basis check_0aaffe2a5415_29 x = .allowed ↔ established check_0aaffe2a5415_29 x :=
  basis_iff check_0aaffe2a5415_29 x
example : tests check_0aaffe2a5415_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140188243ee0bb74e1
原文节选
第五条（节选）　有特殊需要时，可以临时召集。
条件许可行为
-/
def check_9cd8f479527a_5 : Rule := ⟨.may, some "有特殊需要时", none, "临时召集"⟩
theorem rule_9cd8f479527a_5 (x : Request) :
    basis check_9cd8f479527a_5 x = .allowed ↔ established check_9cd8f479527a_5 x :=
  basis_iff check_9cd8f479527a_5 x
example : tests check_9cd8f479527a_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第十七条（节选）　市人民政府可以向市人大常委会提出个别副市长和由市人大常委会任命的市人民政府其他组成人员的撤职案。
主体许可行为
-/
def check_ca8334b4bb06_17 : Rule := ⟨.may, none, some "市人民政府", "向市人大常委会提出个别副市长和由市人大常委会任命的市人民政府其他组成人员的撤职案"⟩
theorem rule_ca8334b4bb06_17 (x : Request) :
    basis check_ca8334b4bb06_17 x = .allowed ↔ established check_ca8334b4bb06_17 x :=
  basis_iff check_ca8334b4bb06_17 x
example : tests check_ca8334b4bb06_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第七条（节选）　遇有特殊需要时，可以临时召集常务委员会会议。
条件许可行为
-/
def check_9873515ea450_7 : Rule := ⟨.may, some "遇有特殊需要时", none, "临时召集常务委员会会议"⟩
theorem rule_9873515ea450_7 (x : Request) :
    basis check_9873515ea450_7 x = .allowed ↔ established check_9873515ea450_7 x :=
  basis_iff check_9873515ea450_7 x
example : tests check_9873515ea450_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第二十六条（节选）　在审议议案时，常务委员会组成人员可以提出询问。
条件许可行为
-/
def check_9873515ea450_26 : Rule := ⟨.may, some "在审议议案时", some "常务委员会组成人员", "提出询问"⟩
theorem rule_9873515ea450_26 (x : Request) :
    basis check_9873515ea450_26 x = .allowed ↔ established check_9873515ea450_26 x :=
  basis_iff check_9873515ea450_26 x
example : tests check_9873515ea450_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第三十一条（节选）　报告人因故不能到会报告时，可以委托市人民政府其他组成人员、副主任、副院长、副检察长作报告。
条件许可行为
-/
def check_9873515ea450_31 : Rule := ⟨.may, some "报告人因故不能到会报告时", none, "委托市人民政府其他组成人员、副主任、副院长、副检察长作报告"⟩
theorem rule_9873515ea450_31 (x : Request) :
    basis check_9873515ea450_31 x = .allowed ↔ established check_9873515ea450_31 x :=
  basis_iff check_9873515ea450_31 x
example : tests check_9873515ea450_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第五十九条（节选）　各代表团审议工作报告和议案时，代表可以向有关国家机关提出询问。
条件许可行为
-/
def check_ba56b5dabdff_59 : Rule := ⟨.may, some "各代表团审议工作报告和议案时", some "代表", "向有关国家机关提出询问"⟩
theorem rule_ba56b5dabdff_59 (x : Request) :
    basis check_ba56b5dabdff_59 x = .allowed ↔ established check_ba56b5dabdff_59 x :=
  basis_iff check_ba56b5dabdff_59 x
example : tests check_ba56b5dabdff_59 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第六十五条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_ba56b5dabdff_65 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_ba56b5dabdff_65 (x : Request) :
    basis check_ba56b5dabdff_65 x = .allowed ↔ established check_ba56b5dabdff_65 x :=
  basis_iff check_ba56b5dabdff_65 x
example : tests check_ba56b5dabdff_65 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
原文节选
第七条（节选）　不符合规定的，企业有权拒绝缴纳。
条件权利行使
-/
def check_b9d7096a1780_7 : Rule := ⟨.right, some "不符合规定的", some "企业", "拒绝缴纳"⟩
theorem rule_b9d7096a1780_7 (x : Request) :
    basis check_b9d7096a1780_7 x = .entitled ↔ established check_b9d7096a1780_7 x :=
  basis_iff check_b9d7096a1780_7 x
example : tests check_b9d7096a1780_7 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第八十条（节选）　对存在损害营商环境行为的，营商环境建设工作机构可以责令本级政府所属部门或者下级人民政府和有关部门改正；
条件许可行为
-/
def check_45549668c7df_80 : Rule := ⟨.may, some "对存在损害营商环境行为的", some "营商环境建设工作机构", "责令本级政府所属部门或者下级人民政府和有关部门改正"⟩
theorem rule_45549668c7df_80 (x : Request) :
    basis check_45549668c7df_80 x = .allowed ↔ established check_45549668c7df_80 x :=
  basis_iff check_45549668c7df_80 x
example : tests check_45549668c7df_80 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文节选
第十一条（节选）　职工有权督促所在单位按照规定为其设立住房公积金账户、缴存住房公积金；
主体权利行使
-/
def check_d5befb561a8b_11 : Rule := ⟨.right, none, some "职工", "督促所在单位按照规定为其设立住房公积金账户、缴存住房公积金"⟩
theorem rule_d5befb561a8b_11 (x : Request) :
    basis check_d5befb561a8b_11 x = .entitled ↔ established check_d5befb561a8b_11 x :=
  basis_iff check_d5befb561a8b_11 x
example : tests check_d5befb561a8b_11 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文节选
第四十条（节选）　逾期仍不缴存的，可以申请人民法院强制执行。
条件许可行为
-/
def check_d5befb561a8b_40 : Rule := ⟨.may, some "逾期仍不缴存的", none, "申请人民法院强制执行"⟩
theorem rule_d5befb561a8b_40 (x : Request) :
    basis check_d5befb561a8b_40 x = .allowed ↔ established check_d5befb561a8b_40 x :=
  basis_iff check_d5befb561a8b_40 x
example : tests check_d5befb561a8b_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第三十八条（节选）　城市用水总需求超过总供给能力时，市、县（市）区人民政府可以决定采取限时限量供水、避峰用水等措施。
条件许可行为
-/
def check_7b8391d0e3f8_38 : Rule := ⟨.may, some "城市用水总需求超过总供给能力时", some "市、县（市）区人民政府", "决定采取限时限量供水、避峰用水等措施"⟩
theorem rule_7b8391d0e3f8_38 (x : Request) :
    basis check_7b8391d0e3f8_38 x = .allowed ↔ established check_7b8391d0e3f8_38 x :=
  basis_iff check_7b8391d0e3f8_38 x
example : tests check_7b8391d0e3f8_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第四十五条（节选）　用户对水表计量有异议的，可以向法定计量检定机构申请校检。
条件许可行为
-/
def check_7b8391d0e3f8_45 : Rule := ⟨.may, some "用户对水表计量有异议的", none, "向法定计量检定机构申请校检"⟩
theorem rule_7b8391d0e3f8_45 (x : Request) :
    basis check_7b8391d0e3f8_45 x = .allowed ↔ established check_7b8391d0e3f8_45 x :=
  basis_iff check_7b8391d0e3f8_45 x
example : tests check_7b8391d0e3f8_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第十九条（节选）　市、县（市）区人民政府及其有关部门可以采用长期租赁、先租赁后出让、弹性年期供应等方式向中小企业供应产业用地。
主体许可行为
-/
def check_4fb0b796d6ac_19 : Rule := ⟨.may, none, some "市、县（市）区人民政府及其有关部门", "采用长期租赁、先租赁后出让、弹性年期供应等方式向中小企业供应产业用地"⟩
theorem rule_4fb0b796d6ac_19 (x : Request) :
    basis check_4fb0b796d6ac_19 x = .allowed ↔ established check_4fb0b796d6ac_19 x :=
  basis_iff check_4fb0b796d6ac_19 x
example : tests check_4fb0b796d6ac_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第十二条（节选）　捐赠资金、设施和器材的，可以依法享受有关税收优惠政策。
条件许可行为
-/
def check_a12901c45cbf_12 : Rule := ⟨.may, some "捐赠资金、设施和器材的", none, "依法享受有关税收优惠政策"⟩
theorem rule_a12901c45cbf_12 (x : Request) :
    basis check_a12901c45cbf_12 x = .allowed ↔ established check_a12901c45cbf_12 x :=
  basis_iff check_a12901c45cbf_12 x
example : tests check_a12901c45cbf_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第二十四条（节选）　公民正在受到犬只的人身伤害时，可以采取必要的防卫措施。
条件许可行为
-/
def check_f608e370159b_24 : Rule := ⟨.may, some "公民正在受到犬只的人身伤害时", none, "采取必要的防卫措施"⟩
theorem rule_f608e370159b_24 (x : Request) :
    basis check_f608e370159b_24 x = .allowed ↔ established check_f608e370159b_24 x :=
  basis_iff check_f608e370159b_24 x
example : tests check_f608e370159b_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第十二条（节选）　存量商业服务用地等其他用地用于养老服务设施建设的，可以按照适老化设计要求调整户均面积、租赁期限、车位配比以及消防审验等土地和规划要求。
条件许可行为
-/
def check_1f7058b70cb9_12 : Rule := ⟨.may, some "存量商业服务用地等其他用地用于养老服务设施建设的", none, "按照适老化设计要求调整户均面积、租赁期限、车位配比以及消防审验等土地和规划要求"⟩
theorem rule_1f7058b70cb9_12 (x : Request) :
    basis check_1f7058b70cb9_12 x = .allowed ↔ established check_1f7058b70cb9_12 x :=
  basis_iff check_1f7058b70cb9_12 x
example : tests check_1f7058b70cb9_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第三十三条（节选）　居住分散、地形条件复杂、人口较少的，可以因地制宜采取户用污水处理设施。
条件许可行为
-/
def check_b66879de6dcf_33 : Rule := ⟨.may, some "居住分散、地形条件复杂、人口较少的", none, "因地制宜采取户用污水处理设施"⟩
theorem rule_b66879de6dcf_33 (x : Request) :
    basis check_b66879de6dcf_33 x = .allowed ↔ established check_b66879de6dcf_33 x :=
  basis_iff check_b66879de6dcf_33 x
example : tests check_b66879de6dcf_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第二十七条（节选）　各方面意见比较一致的，可以经一次常务委员会会议审议后交付表决；
条件许可行为
-/
def check_3808b0159140_27 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经一次常务委员会会议审议后交付表决"⟩
theorem rule_3808b0159140_27 (x : Request) :
    basis check_3808b0159140_27 x = .allowed ↔ established check_3808b0159140_27 x :=
  basis_iff check_3808b0159140_27 x
example : tests check_3808b0159140_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第十条（节选）　房屋征收部门或者房屋征收实施单位可以依法委托具备相应资质或者能力的单位承担测绘、预评估、房屋拆除、法律服务等专业性工作。
主体许可行为
-/
def check_71d2fef7b361_10 : Rule := ⟨.may, none, some "房屋征收部门或者房屋征收实施单位", "依法委托具备相应资质或者能力的单位承担测绘、预评估、房屋拆除、法律服务等专业性工作"⟩
theorem rule_71d2fef7b361_10 (x : Request) :
    basis check_71d2fef7b361_10 x = .allowed ↔ established check_71d2fef7b361_10 x :=
  basis_iff check_71d2fef7b361_10 x
example : tests check_71d2fef7b361_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第九条（节选）　任何单位和个人有权就涉及其利害关系的建设活动是否符合规划的要求向城乡规划主管部门查询。
主体权利行使
-/
def check_5152916e18a2_9 : Rule := ⟨.right, none, some "任何单位和个人", "就涉及其利害关系的建设活动是否符合规划的要求向城乡规划主管部门查询"⟩
theorem rule_5152916e18a2_9 (x : Request) :
    basis check_5152916e18a2_9 x = .entitled ↔ established check_5152916e18a2_9 x :=
  basis_iff check_5152916e18a2_9 x
example : tests check_5152916e18a2_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第十五条（节选）　审验合格的，可以继续营运；
条件许可行为
-/
def check_8fad988accee_15 : Rule := ⟨.may, some "审验合格的", none, "继续营运"⟩
theorem rule_8fad988accee_15 (x : Request) :
    basis check_8fad988accee_15 x = .allowed ↔ established check_8fad988accee_15 x :=
  basis_iff check_8fad988accee_15 x
example : tests check_8fad988accee_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第四十七条（节选）　城市管理委员会办公室发现城市管理有关部门、街道办事处、乡（镇）人民政府不履行法定城市管理职责或者履行职责不符合规定要求的，可以直接向其提出书面整改建议；
条件许可行为
-/
def check_0b4d06f02c98_47 : Rule := ⟨.may, some "城市管理委员会办公室发现城市管理有关部门、街道办事处、乡（镇）人民政府不履行法定城市管理职责或者履行职责不符合规定要求的", none, "直接向其提出书面整改建议"⟩
theorem rule_0b4d06f02c98_47 (x : Request) :
    basis check_0b4d06f02c98_47 x = .allowed ↔ established check_0b4d06f02c98_47 x :=
  basis_iff check_0b4d06f02c98_47 x
example : tests check_0b4d06f02c98_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第十八条（节选）　登记机构将申请登记事项记载于房屋登记簿之前，申请人可以撤回登记申请。
条件许可行为
-/
def check_d00e61dcbfa1_18 : Rule := ⟨.may, some "登记机构将申请登记事项记载于房屋登记簿之前", some "申请人", "撤回登记申请"⟩
theorem rule_d00e61dcbfa1_18 (x : Request) :
    basis check_d00e61dcbfa1_18 x = .allowed ↔ established check_d00e61dcbfa1_18 x :=
  basis_iff check_d00e61dcbfa1_18 x
example : tests check_d00e61dcbfa1_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第五十二条（节选）　当事人协议确定或者人民法院、仲裁委员会生效的法律文书确定了债权数额的，登记机构可以依照当事人一方的申请将债权数额确定的依据、事实记载于房屋登记簿。
条件许可行为
-/
def check_d00e61dcbfa1_52 : Rule := ⟨.may, some "当事人协议确定或者人民法院、仲裁委员会生效的法律文书确定了债权数额的", some "登记机构", "依照当事人一方的申请将债权数额确定的依据、事实记载于房屋登记簿"⟩
theorem rule_d00e61dcbfa1_52 (x : Request) :
    basis check_d00e61dcbfa1_52 x = .allowed ↔ established check_d00e61dcbfa1_52 x :=
  basis_iff check_d00e61dcbfa1_52 x
example : tests check_d00e61dcbfa1_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市档案征集条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128249bbf66e0
原文节选
第二十一条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_7edb59493f97_21 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_7edb59493f97_21 (x : Request) :
    basis check_7edb59493f97_21 x = .allowed ↔ established check_7edb59493f97_21 x :=
  basis_iff check_7edb59493f97_21 x
example : tests check_7edb59493f97_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第二十五条（节选）　协商无效的，可以向共同的上级人民政府申请调解处理。
条件许可行为
-/
def check_08b28a7c83e7_25 : Rule := ⟨.may, some "协商无效的", none, "向共同的上级人民政府申请调解处理"⟩
theorem rule_08b28a7c83e7_25 (x : Request) :
    basis check_08b28a7c83e7_25 x = .allowed ↔ established check_08b28a7c83e7_25 x :=
  basis_iff check_08b28a7c83e7_25 x
example : tests check_08b28a7c83e7_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第三十四条（节选）　协商不成的，水行政主管部门可以会同有关部门调解处理。
条件许可行为
-/
def check_16ca5008cc00_34 : Rule := ⟨.may, some "协商不成的", some "水行政主管部门", "会同有关部门调解处理"⟩
theorem rule_16ca5008cc00_34 (x : Request) :
    basis check_16ca5008cc00_34 x = .allowed ↔ established check_16ca5008cc00_34 x :=
  basis_iff check_16ca5008cc00_34 x
example : tests check_16ca5008cc00_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第四十三条（节选）　任何组织或者个人发现危及电梯安全的行为或者电梯存在安全隐患的，可以向电梯所在地特种设备监管等相关部门投诉、举报。
条件许可行为
-/
def check_e17ad2032e30_43 : Rule := ⟨.may, some "任何组织或者个人发现危及电梯安全的行为或者电梯存在安全隐患的", none, "向电梯所在地特种设备监管等相关部门投诉、举报"⟩
theorem rule_e17ad2032e30_43 (x : Request) :
    basis check_e17ad2032e30_43 x = .allowed ↔ established check_e17ad2032e30_43 x :=
  basis_iff check_e17ad2032e30_43 x
example : tests check_e17ad2032e30_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第十四条（节选）　知识产权纠纷经依法设立的调解组织调解达成调解协议的，双方当事人可以依法共同向人民法院申请司法确认。
条件许可行为
-/
def check_1aab154be14b_14 : Rule := ⟨.may, some "知识产权纠纷经依法设立的调解组织调解达成调解协议的", some "双方当事人", "依法共同向人民法院申请司法确认"⟩
theorem rule_1aab154be14b_14 (x : Request) :
    basis check_1aab154be14b_14 x = .allowed ↔ established check_1aab154be14b_14 x :=
  basis_iff check_1aab154be14b_14 x
example : tests check_1aab154be14b_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第二十七条（节选）　院前医疗急救人员可以将院前医疗急救服务过程中产生的医疗废弃物交由接诊医疗机构按照国家有关规定处置。
主体许可行为
-/
def check_ce4d30c74586_27 : Rule := ⟨.may, none, some "院前医疗急救人员", "将院前医疗急救服务过程中产生的医疗废弃物交由接诊医疗机构按照国家有关规定处置"⟩
theorem rule_ce4d30c74586_27 (x : Request) :
    basis check_ce4d30c74586_27 x = .allowed ↔ established check_ce4d30c74586_27 x :=
  basis_iff check_ce4d30c74586_27 x
example : tests check_ce4d30c74586_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第三十八条（节选）　急救车辆执行院前医疗急救任务时，可以使用公交专用车道、应急车道和内部通道；
条件许可行为
-/
def check_ce4d30c74586_38 : Rule := ⟨.may, some "急救车辆执行院前医疗急救任务时", none, "使用公交专用车道、应急车道和内部通道"⟩
theorem rule_ce4d30c74586_38 (x : Request) :
    basis check_ce4d30c74586_38 x = .allowed ↔ established check_ce4d30c74586_38 x :=
  basis_iff check_ce4d30c74586_38 x
example : tests check_ce4d30c74586_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第七条（节选）　市、县（市）区人民政府可以向社会力量购买精神卫生的预防、治疗和康复服务。
主体许可行为
-/
def check_8107e6000256_7 : Rule := ⟨.may, none, some "市、县（市）区人民政府", "向社会力量购买精神卫生的预防、治疗和康复服务"⟩
theorem rule_8107e6000256_7 (x : Request) :
    basis check_8107e6000256_7 x = .allowed ↔ established check_8107e6000256_7 x :=
  basis_iff check_8107e6000256_7 x
example : tests check_8107e6000256_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第三十九条（节选）　老年人因其合法权益受侵害提起诉讼交纳诉讼费确有困难的，可以缓交、减交或者免交；
条件许可行为
-/
def check_9463d9cc8fa7_39 : Rule := ⟨.may, some "老年人因其合法权益受侵害提起诉讼交纳诉讼费确有困难的", none, "缓交、减交或者免交"⟩
theorem rule_9463d9cc8fa7_39 (x : Request) :
    basis check_9463d9cc8fa7_39 x = .allowed ↔ established check_9463d9cc8fa7_39 x :=
  basis_iff check_9463d9cc8fa7_39 x
example : tests check_9463d9cc8fa7_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第五十条（节选）　公民、法人和其他组织有权对侵犯老年人合法权益的行为向有关部门或者老龄工作机构投诉或者举报。
主体权利行使
-/
def check_9463d9cc8fa7_50 : Rule := ⟨.right, none, some "公民、法人和其他组织", "对侵犯老年人合法权益的行为向有关部门或者老龄工作机构投诉或者举报"⟩
theorem rule_9463d9cc8fa7_50 (x : Request) :
    basis check_9463d9cc8fa7_50 x = .entitled ↔ established check_9463d9cc8fa7_50 x :=
  basis_iff check_9463d9cc8fa7_50 x
example : tests check_9463d9cc8fa7_50 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b
原文节选
第十八条（节选）　市人大常委会可以通过听取审议工作报告和组织执法检查、代表视察、专题调查等方式对预算执行情况进行监督和检查。
主体许可行为
-/
def check_977e3322a93b_18 : Rule := ⟨.may, none, some "市人大常委会", "通过听取审议工作报告和组织执法检查、代表视察、专题调查等方式对预算执行情况进行监督和检查"⟩
theorem rule_977e3322a93b_18 (x : Request) :
    basis check_977e3322a93b_18 x = .allowed ↔ established check_977e3322a93b_18 x :=
  basis_iff check_977e3322a93b_18 x
example : tests check_977e3322a93b_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第七条（节选）　金融、海关等单位可以在度假区设立业务窗口或者分支机构。
主体许可行为
-/
def check_1be11c7ab170_7 : Rule := ⟨.may, none, some "金融、海关等单位", "在度假区设立业务窗口或者分支机构"⟩
theorem rule_1be11c7ab170_7 (x : Request) :
    basis check_1be11c7ab170_7 x = .allowed ↔ established check_1be11c7ab170_7 x :=
  basis_iff check_1be11c7ab170_7 x
example : tests check_1be11c7ab170_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第十九条（节选）　境内外任何组织和个人可以依法在高新区投资、兴办企业或者设立机构。
主体许可行为
-/
def check_4604e8b75234_19 : Rule := ⟨.may, none, some "境内外任何组织和个人", "依法在高新区投资、兴办企业或者设立机构"⟩
theorem rule_4604e8b75234_19 (x : Request) :
    basis check_4604e8b75234_19 x = .allowed ↔ established check_4604e8b75234_19 x :=
  basis_iff check_4604e8b75234_19 x
example : tests check_4604e8b75234_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第二十一条（节选）　市人民政府可以对技术创新活动给予资金支持。
主体许可行为
-/
def check_4604e8b75234_21 : Rule := ⟨.may, none, some "市人民政府", "对技术创新活动给予资金支持"⟩
theorem rule_4604e8b75234_21 (x : Request) :
    basis check_4604e8b75234_21 x = .allowed ↔ established check_4604e8b75234_21 x :=
  basis_iff check_4604e8b75234_21 x
example : tests check_4604e8b75234_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第二十九条（节选）　风险投资机构在高新区对高新技术企业的投资额占总投资额的比重达到一定比例后，可以享受高新区有关高新技术企业的优惠政策。
条件许可行为
-/
def check_4604e8b75234_29 : Rule := ⟨.may, some "风险投资机构在高新区对高新技术企业的投资额占总投资额的比重达到一定比例后", none, "享受高新区有关高新技术企业的优惠政策"⟩
theorem rule_4604e8b75234_29 (x : Request) :
    basis check_4604e8b75234_29 x = .allowed ↔ established check_4604e8b75234_29 x :=
  basis_iff check_4604e8b75234_29 x
example : tests check_4604e8b75234_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第三十条（节选）　高新区的风险投资机构可以采取合伙形式。
主体许可行为
-/
def check_4604e8b75234_30 : Rule := ⟨.may, none, some "高新区的风险投资机构", "采取合伙形式"⟩
theorem rule_4604e8b75234_30 (x : Request) :
    basis check_4604e8b75234_30 x = .allowed ↔ established check_4604e8b75234_30 x :=
  basis_iff check_4604e8b75234_30 x
example : tests check_4604e8b75234_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第三十一条（节选）　风险投资机构可以以其全额资本进行投资。
主体许可行为
-/
def check_4604e8b75234_31 : Rule := ⟨.may, none, some "风险投资机构", "以其全额资本进行投资"⟩
theorem rule_4604e8b75234_31 (x : Request) :
    basis check_4604e8b75234_31 x = .allowed ↔ established check_4604e8b75234_31 x :=
  basis_iff check_4604e8b75234_31 x
example : tests check_4604e8b75234_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第四十条（节选）　在高新区工作的留学人员已加入外国国籍的，可以向公安机关申办两年有效的外国人居留证和一年多次出入境签证；
条件许可行为
-/
def check_4604e8b75234_40 : Rule := ⟨.may, some "在高新区工作的留学人员已加入外国国籍的", none, "向公安机关申办两年有效的外国人居留证和一年多次出入境签证"⟩
theorem rule_4604e8b75234_40 (x : Request) :
    basis check_4604e8b75234_40 x = .allowed ↔ established check_4604e8b75234_40 x :=
  basis_iff check_4604e8b75234_40 x
example : tests check_4604e8b75234_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
