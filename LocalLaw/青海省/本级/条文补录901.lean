import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第二十四条（节选）　专利纠纷经过调解达成协议的，双方当事人可以就调解协议书共同向有管辖权的人民法院申请司法确认。
条件许可行为
-/
def check_aeb4c8f906f4_24 : Rule := ⟨.may, some "专利纠纷经过调解达成协议的", some "双方当事人", "就调解协议书共同向有管辖权的人民法院申请司法确认"⟩
theorem rule_aeb4c8f906f4_24 (x : Request) :
    basis check_aeb4c8f906f4_24 x = .allowed ↔ established check_aeb4c8f906f4_24 x :=
  basis_iff check_aeb4c8f906f4_24 x
example : tests check_aeb4c8f906f4_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第二十九条（节选）　任何单位和个人有权向专利管理部门投诉、举报专利违法行为。
主体权利行使
-/
def check_aeb4c8f906f4_29 : Rule := ⟨.right, none, some "任何单位和个人", "向专利管理部门投诉、举报专利违法行为"⟩
theorem rule_aeb4c8f906f4_29 (x : Request) :
    basis check_aeb4c8f906f4_29 x = .entitled ↔ established check_aeb4c8f906f4_29 x :=
  basis_iff check_aeb4c8f906f4_29 x
example : tests check_aeb4c8f906f4_29 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第四十一条（节选）　代表不足三人的，可以就近联合编组。
条件许可行为
-/
def check_9b97a36c3f65_41 : Rule := ⟨.may, some "代表不足三人的", none, "就近联合编组"⟩
theorem rule_9b97a36c3f65_41 (x : Request) :
    basis check_9b97a36c3f65_41 x = .allowed ↔ established check_9b97a36c3f65_41 x :=
  basis_iff check_9b97a36c3f65_41 x
example : tests check_9b97a36c3f65_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省人大常委会同省人民代表大会代表的联系办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f567923599
原文节选
第九条（节选）　对办理不认真的，省人大代表可以向承办单位提出询问。
条件许可行为
-/
def check_aab7dead4818_9 : Rule := ⟨.may, some "对办理不认真的", some "省人大代表", "向承办单位提出询问"⟩
theorem rule_aab7dead4818_9 (x : Request) :
    basis check_aab7dead4818_9 x = .allowed ↔ established check_aab7dead4818_9 x :=
  basis_iff check_aab7dead4818_9 x
example : tests check_aab7dead4818_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第二十八条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_e847b4816944_28 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_e847b4816944_28 (x : Request) :
    basis check_e847b4816944_28 x = .allowed ↔ established check_e847b4816944_28 x :=
  basis_iff check_e847b4816944_28 x
example : tests check_e847b4816944_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第六十七条（节选）　省人民代表大会有关专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规有关规定进行立法后评估。
主体许可行为
-/
def check_e847b4816944_67 : Rule := ⟨.may, none, some "省人民代表大会有关专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规有关规定进行立法后评估"⟩
theorem rule_e847b4816944_67 (x : Request) :
    basis check_e847b4816944_67 x = .allowed ↔ established check_e847b4816944_67 x :=
  basis_iff check_e847b4816944_67 x
example : tests check_e847b4816944_67 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第十三条（节选）　常务委员会可以撤销下一级人民代表大会及其常务委员会的不适当的决议。
主体许可行为
-/
def check_07c7abefa00e_13 : Rule := ⟨.may, none, some "常务委员会", "撤销下一级人民代表大会及其常务委员会的不适当的决议"⟩
theorem rule_07c7abefa00e_13 (x : Request) :
    basis check_07c7abefa00e_13 x = .allowed ↔ established check_07c7abefa00e_13 x :=
  basis_iff check_07c7abefa00e_13 x
example : tests check_07c7abefa00e_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第十七条（节选）　在省人民代表大会闭会期间，常务委员会可以决定接受省人民代表大会选举的国家机关工作人员的辞职。
条件许可行为
-/
def check_07c7abefa00e_17 : Rule := ⟨.may, some "在省人民代表大会闭会期间", some "常务委员会", "决定接受省人民代表大会选举的国家机关工作人员的辞职"⟩
theorem rule_07c7abefa00e_17 (x : Request) :
    basis check_07c7abefa00e_17 x = .allowed ↔ established check_07c7abefa00e_17 x :=
  basis_iff check_07c7abefa00e_17 x
example : tests check_07c7abefa00e_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第十七条（节选）　常务委员会举行全体会议时，可以根据会议议程设立旁听席。
条件许可行为
-/
def check_e2000a668a9f_17 : Rule := ⟨.may, some "常务委员会举行全体会议时", none, "根据会议议程设立旁听席"⟩
theorem rule_e2000a668a9f_17 (x : Request) :
    basis check_e2000a668a9f_17 x = .allowed ↔ established check_e2000a668a9f_17 x :=
  basis_iff check_e2000a668a9f_17 x
example : tests check_e2000a668a9f_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第五十六条（节选）　省人民代表大会可以组织关于特定问题的调查委员会。
主体许可行为
-/
def check_b84ce2eb02a2_56 : Rule := ⟨.may, none, some "省人民代表大会", "组织关于特定问题的调查委员会"⟩
theorem rule_b84ce2eb02a2_56 (x : Request) :
    basis check_b84ce2eb02a2_56 x = .allowed ↔ established check_b84ce2eb02a2_56 x :=
  basis_iff check_b84ce2eb02a2_56 x
example : tests check_b84ce2eb02a2_56 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第五十七条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_b84ce2eb02a2_57 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_b84ce2eb02a2_57 (x : Request) :
    basis check_b84ce2eb02a2_57 x = .allowed ↔ established check_b84ce2eb02a2_57 x :=
  basis_iff check_b84ce2eb02a2_57 x
example : tests check_b84ce2eb02a2_57 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第三十六条（节选）　人力资源和社会保障主管部门可以会同同级工会、企业代表组织等共同协调处理争议。
主体许可行为
-/
def check_2e4dd505878b_36 : Rule := ⟨.may, none, some "人力资源和社会保障主管部门", "会同同级工会、企业代表组织等共同协调处理争议"⟩
theorem rule_2e4dd505878b_36 (x : Request) :
    basis check_2e4dd505878b_36 x = .allowed ↔ established check_2e4dd505878b_36 x :=
  basis_iff check_2e4dd505878b_36 x
example : tests check_2e4dd505878b_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第十条（节选）　各级人民政府和有关部门可以通过合作开发、合作经营、合作建设、组建联合体、股权投资、债权投资、盘活存量资产等方式吸引社会投资。
主体许可行为
-/
def check_b0874dab98fa_10 : Rule := ⟨.may, none, some "各级人民政府和有关部门", "通过合作开发、合作经营、合作建设、组建联合体、股权投资、债权投资、盘活存量资产等方式吸引社会投资"⟩
theorem rule_b0874dab98fa_10 (x : Request) :
    basis check_b0874dab98fa_10 x = .allowed ↔ established check_b0874dab98fa_10 x :=
  basis_iff check_b0874dab98fa_10 x
example : tests check_b0874dab98fa_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584d60d0b0fe8
原文节选
第二十四条（节选）　农村集体经济组织可以依法以集体经营性建设用地使用权入股、联营等形式与其他组织或者个人共同创办中小企业。
主体许可行为
-/
def check_a8c0584e3717_24 : Rule := ⟨.may, none, some "农村集体经济组织", "依法以集体经营性建设用地使用权入股、联营等形式与其他组织或者个人共同创办中小企业"⟩
theorem rule_a8c0584e3717_24 (x : Request) :
    basis check_a8c0584e3717_24 x = .allowed ↔ established check_a8c0584e3717_24 x :=
  basis_iff check_a8c0584e3717_24 x
example : tests check_a8c0584e3717_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第三十七条（节选）　当事人或者其法定代理人认为辅警与案件有直接利害关系或者有其他关系可能影响公正履行职责的，有权申请回避。
条件权利行使
-/
def check_8259e09b21f0_37 : Rule := ⟨.right, some "当事人或者其法定代理人认为辅警与案件有直接利害关系或者有其他关系可能影响公正履行职责的", none, "申请回避"⟩
theorem rule_8259e09b21f0_37 (x : Request) :
    basis check_8259e09b21f0_37 x = .entitled ↔ established check_8259e09b21f0_37 x :=
  basis_iff check_8259e09b21f0_37 x
example : tests check_8259e09b21f0_37 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文节选
第十四条（节选）　出版物批发经营者可以从事出版物零售业务。
主体许可行为
-/
def check_4a241f85d914_14 : Rule := ⟨.may, none, some "出版物批发经营者", "从事出版物零售业务"⟩
theorem rule_4a241f85d914_14 (x : Request) :
    basis check_4a241f85d914_14 x = .allowed ↔ established check_4a241f85d914_14 x :=
  basis_iff check_4a241f85d914_14 x
example : tests check_4a241f85d914_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第十三条（节选）　常务委员会、专门委员会或者议案审查委员会在审议代表议案时，可以邀请代表议案领衔人或者议案其他提出人和有关方面的代表、专家列席会议。
条件许可行为
-/
def check_19b73bc83fbb_13 : Rule := ⟨.may, some "常务委员会、专门委员会或者议案审查委员会在审议代表议案时", none, "邀请代表议案领衔人或者议案其他提出人和有关方面的代表、专家列席会议"⟩
theorem rule_19b73bc83fbb_13 (x : Request) :
    basis check_19b73bc83fbb_13 x = .allowed ↔ established check_19b73bc83fbb_13 x :=
  basis_iff check_19b73bc83fbb_13 x
example : tests check_19b73bc83fbb_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第五十七条（节选）　其主管机关未依法处理的，省人民政府司法行政部门可以依法作出注销司法鉴定机构和司法鉴定人备案登记的决定。
条件许可行为
-/
def check_10e746c3e530_57 : Rule := ⟨.may, some "其主管机关未依法处理的", some "省人民政府司法行政部门", "依法作出注销司法鉴定机构和司法鉴定人备案登记的决定"⟩
theorem rule_10e746c3e530_57 (x : Request) :
    basis check_10e746c3e530_57 x = .allowed ↔ established check_10e746c3e530_57 x :=
  basis_iff check_10e746c3e530_57 x
example : tests check_10e746c3e530_57 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第四十条（节选）　县级以上人民代表大会常务委员会对规范性文件的主动审查工作结束后，备案审查工作机构可以通过备案审查信息平台向制定机关反馈审查结果。
条件许可行为
-/
def check_b29b9a103b77_40 : Rule := ⟨.may, some "县级以上人民代表大会常务委员会对规范性文件的主动审查工作结束后", some "备案审查工作机构", "通过备案审查信息平台向制定机关反馈审查结果"⟩
theorem rule_b29b9a103b77_40 (x : Request) :
    basis check_b29b9a103b77_40 x = .allowed ↔ established check_b29b9a103b77_40 x :=
  basis_iff check_b29b9a103b77_40 x
example : tests check_b29b9a103b77_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第三十九条（节选）　协商不成的，可以委托经依法备案的房地产价格评估机构通过评估确定。
条件许可行为
-/
def check_4379b9a28128_39 : Rule := ⟨.may, some "协商不成的", none, "委托经依法备案的房地产价格评估机构通过评估确定"⟩
theorem rule_4379b9a28128_39 (x : Request) :
    basis check_4379b9a28128_39 x = .allowed ↔ established check_4379b9a28128_39 x :=
  basis_iff check_4379b9a28128_39 x
example : tests check_4379b9a28128_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第五十一条（节选）　开展土地督察时，有权向有关单位或者个人了解督察事项有关情况。
条件权利行使
-/
def check_97e01ac587f5_51 : Rule := ⟨.right, some "开展土地督察时", none, "向有关单位或者个人了解督察事项有关情况"⟩
theorem rule_97e01ac587f5_51 (x : Request) :
    basis check_97e01ac587f5_51 x = .entitled ↔ established check_97e01ac587f5_51 x :=
  basis_iff check_97e01ac587f5_51 x
example : tests check_97e01ac587f5_51 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第四十一条（节选）　负有安全生产监督管理职责的部门可以采取全面检查与随机抽查相结合的方式开展安全生产执法检查。
主体许可行为
-/
def check_4a0c77326696_41 : Rule := ⟨.may, none, some "负有安全生产监督管理职责的部门", "采取全面检查与随机抽查相结合的方式开展安全生产执法检查"⟩
theorem rule_4a0c77326696_41 (x : Request) :
    basis check_4a0c77326696_41 x = .allowed ↔ established check_4a0c77326696_41 x :=
  basis_iff check_4a0c77326696_41 x
example : tests check_4a0c77326696_41 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第四十六条（节选）　县级以上人民政府应急管理部门可以会同其他负有安全生产监督管理职责的部门组建安全生产专家库。
主体许可行为
-/
def check_4a0c77326696_46 : Rule := ⟨.may, none, some "县级以上人民政府应急管理部门", "会同其他负有安全生产监督管理职责的部门组建安全生产专家库"⟩
theorem rule_4a0c77326696_46 (x : Request) :
    basis check_4a0c77326696_46 x = .allowed ↔ established check_4a0c77326696_46 x :=
  basis_iff check_4a0c77326696_46 x
example : tests check_4a0c77326696_46 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第七条（节选）　任何单位和个人有权检举产品质量问题。
主体权利行使
-/
def check_21f017c20b8f_7 : Rule := ⟨.right, none, some "任何单位和个人", "检举产品质量问题"⟩
theorem rule_21f017c20b8f_7 (x : Request) :
    basis check_21f017c20b8f_7 x = .entitled ↔ established check_21f017c20b8f_7 x :=
  basis_iff check_21f017c20b8f_7 x
example : tests check_21f017c20b8f_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文节选
第二十八条（节选）　逾期拒不补缴的，可以并处应缴易地建设费的百分之三的罚款。
条件许可行为
-/
def check_68c14068fbf3_28 : Rule := ⟨.may, some "逾期拒不补缴的", none, "并处应缴易地建设费的百分之三的罚款"⟩
theorem rule_68c14068fbf3_28 (x : Request) :
    basis check_68c14068fbf3_28 x = .allowed ↔ established check_68c14068fbf3_28 x :=
  basis_iff check_68c14068fbf3_28 x
example : tests check_68c14068fbf3_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第十五条（节选）　表示反对的，可以另选他人。
条件许可行为
-/
def check_934efe060df5_15 : Rule := ⟨.may, some "表示反对的", none, "另选他人"⟩
theorem rule_934efe060df5_15 (x : Request) :
    basis check_934efe060df5_15 x = .allowed ↔ established check_934efe060df5_15 x :=
  basis_iff check_934efe060df5_15 x
example : tests check_934efe060df5_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第十六条（节选）　代表在审议议案和报告时，可以向本级有关国家机关提出询问。
条件许可行为
-/
def check_934efe060df5_16 : Rule := ⟨.may, some "代表在审议议案和报告时", none, "向本级有关国家机关提出询问"⟩
theorem rule_934efe060df5_16 (x : Request) :
    basis check_934efe060df5_16 x = .allowed ↔ established check_934efe060df5_16 x :=
  basis_iff check_934efe060df5_16 x
example : tests check_934efe060df5_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第二十三条（节选）　代表可以通过多种方式听取、反映原选区选民或者原选举单位的意见和要求。
主体许可行为
-/
def check_934efe060df5_23 : Rule := ⟨.may, none, some "代表", "通过多种方式听取、反映原选区选民或者原选举单位的意见和要求"⟩
theorem rule_934efe060df5_23 (x : Request) :
    basis check_934efe060df5_23 x = .allowed ↔ established check_934efe060df5_23 x :=
  basis_iff check_934efe060df5_23 x
example : tests check_934efe060df5_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第二十七条（节选）　代表可以持代表证就地进行视察。
主体许可行为
-/
def check_934efe060df5_27 : Rule := ⟨.may, none, some "代表", "持代表证就地进行视察"⟩
theorem rule_934efe060df5_27 (x : Request) :
    basis check_934efe060df5_27 x = .allowed ↔ established check_934efe060df5_27 x :=
  basis_iff check_934efe060df5_27 x
example : tests check_934efe060df5_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第三十二条（节选）　县、自治县、不设区的市、市辖区的人民代表大会代表可以列席原选区所在的乡、民族乡、镇的人民代表大会会议。
主体许可行为
-/
def check_934efe060df5_32 : Rule := ⟨.may, none, some "县、自治县、不设区的市、市辖区的人民代表大会代表", "列席原选区所在的乡、民族乡、镇的人民代表大会会议"⟩
theorem rule_934efe060df5_32 (x : Request) :
    basis check_934efe060df5_32 x = .allowed ↔ established check_934efe060df5_32 x :=
  basis_iff check_934efe060df5_32 x
example : tests check_934efe060df5_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第三十四条（节选）　代表在本级人民代表大会闭会期间，有权向本级人民代表大会常务委员会或者乡镇人民代表大会主席团提出对各方面工作的建议、批评和意见。
条件权利行使
-/
def check_934efe060df5_34 : Rule := ⟨.right, some "代表在本级人民代表大会闭会期间", none, "向本级人民代表大会常务委员会或者乡镇人民代表大会主席团提出对各方面工作的建议、批评和意见"⟩
theorem rule_934efe060df5_34 (x : Request) :
    basis check_934efe060df5_34 x = .entitled ↔ established check_934efe060df5_34 x :=
  basis_iff check_934efe060df5_34 x
example : tests check_934efe060df5_34 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第二十四条（节选）　不能产生一名代表的，可以联合划分选区。
条件许可行为
-/
def check_3f133be2ef77_24 : Rule := ⟨.may, some "不能产生一名代表的", none, "联合划分选区"⟩
theorem rule_3f133be2ef77_24 (x : Request) :
    basis check_3f133be2ef77_24 x = .allowed ↔ established check_3f133be2ef77_24 x :=
  basis_iff check_3f133be2ef77_24 x
example : tests check_3f133be2ef77_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第四十三条（节选）　选民如果是文盲或者因残疾不能写选票的，可以委托他信任的人代写。
条件许可行为
-/
def check_3f133be2ef77_43 : Rule := ⟨.may, some "选民如果是文盲或者因残疾不能写选票的", none, "委托他信任的人代写"⟩
theorem rule_3f133be2ef77_43 (x : Request) :
    basis check_3f133be2ef77_43 x = .allowed ↔ established check_3f133be2ef77_43 x :=
  basis_iff check_3f133be2ef77_43 x
example : tests check_3f133be2ef77_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第三十二条（节选）　通过转让、互换方式依法取得土地承包经营权后，可以依法再流转。
条件许可行为
-/
def check_3f743455ffc4_32 : Rule := ⟨.may, some "通过转让、互换方式依法取得土地承包经营权后", none, "依法再流转"⟩
theorem rule_3f743455ffc4_32 (x : Request) :
    basis check_3f743455ffc4_32 x = .allowed ↔ established check_3f743455ffc4_32 x :=
  basis_iff check_3f743455ffc4_32 x
example : tests check_3f743455ffc4_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第三十四条（节选）　参加执法检查的人民代表大会代表可以列席会议。
主体许可行为
-/
def check_29cdf146ee94_34 : Rule := ⟨.may, none, some "参加执法检查的人民代表大会代表", "列席会议"⟩
theorem rule_29cdf146ee94_34 (x : Request) :
    basis check_29cdf146ee94_34 x = .allowed ↔ established check_29cdf146ee94_34 x :=
  basis_iff check_29cdf146ee94_34 x
example : tests check_29cdf146ee94_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第四十九条（节选）　常务委员会在本级人民代表大会闭会期间，可以决定撤销本级人民政府个别副省长、副市长、副州长、副县长、副区长的职务；
条件许可行为
-/
def check_29cdf146ee94_49 : Rule := ⟨.may, some "常务委员会在本级人民代表大会闭会期间", none, "决定撤销本级人民政府个别副省长、副市长、副州长、副县长、副区长的职务"⟩
theorem rule_29cdf146ee94_49 (x : Request) :
    basis check_29cdf146ee94_49 x = .allowed ↔ established check_29cdf146ee94_49 x :=
  basis_iff check_29cdf146ee94_49 x
example : tests check_29cdf146ee94_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第十五条（节选）　居民委员会可以根据实际情况设立人民调解、治安保卫、计划生育、文化卫生和民政福利等委员会；
主体许可行为
-/
def check_2e3d8934cd13_15 : Rule := ⟨.may, none, some "居民委员会", "根据实际情况设立人民调解、治安保卫、计划生育、文化卫生和民政福利等委员会"⟩
theorem rule_2e3d8934cd13_15 (x : Request) :
    basis check_2e3d8934cd13_15 x = .allowed ↔ established check_2e3d8934cd13_15 x :=
  basis_iff check_2e3d8934cd13_15 x
example : tests check_2e3d8934cd13_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第十四条（节选）　不足十人的，可以在工会委员会中设立女职工委员。
条件许可行为
-/
def check_caa763980188_14 : Rule := ⟨.may, some "不足十人的", none, "在工会委员会中设立女职工委员"⟩
theorem rule_caa763980188_14 (x : Request) :
    basis check_caa763980188_14 x = .allowed ↔ established check_caa763980188_14 x :=
  basis_iff check_caa763980188_14 x
example : tests check_caa763980188_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第三十三条（节选）　有关单位和个人有权查询违规行为处理结果记录。
主体权利行使
-/
def check_d9776e78a871_33 : Rule := ⟨.right, none, some "有关单位和个人", "查询违规行为处理结果记录"⟩
theorem rule_d9776e78a871_33 (x : Request) :
    basis check_d9776e78a871_33 x = .entitled ↔ established check_d9776e78a871_33 x :=
  basis_iff check_d9776e78a871_33 x
example : tests check_d9776e78a871_33 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第二十二条（节选）　对享受最低生活保障待遇的城镇居民和农村、牧区的易返贫致贫人口住院分娩的，可以减免费用。
条件许可行为
-/
def check_6fb228e6e27c_22 : Rule := ⟨.may, some "对享受最低生活保障待遇的城镇居民和农村、牧区的易返贫致贫人口住院分娩的", none, "减免费用"⟩
theorem rule_6fb228e6e27c_22 (x : Request) :
    basis check_6fb228e6e27c_22 x = .allowed ↔ established check_6fb228e6e27c_22 x :=
  basis_iff check_6fb228e6e27c_22 x
example : tests check_6fb228e6e27c_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第四十二条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_92ee84967417_42 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_92ee84967417_42 (x : Request) :
    basis check_92ee84967417_42 x = .allowed ↔ established check_92ee84967417_42 x :=
  basis_iff check_92ee84967417_42 x
example : tests check_92ee84967417_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第十八条（节选）　当事人对处理决定不服的，可以依法向人民法院起诉。
条件许可行为
-/
def check_d4ff5d87c899_18 : Rule := ⟨.may, some "当事人对处理决定不服的", none, "依法向人民法院起诉"⟩
theorem rule_d4ff5d87c899_18 (x : Request) :
    basis check_d4ff5d87c899_18 x = .allowed ↔ established check_d4ff5d87c899_18 x :=
  basis_iff check_d4ff5d87c899_18 x
example : tests check_d4ff5d87c899_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第六十二条（节选）　不出具省财政部门统一制发的罚款收据的，当事人有权拒绝缴纳罚款。
条件权利行使
-/
def check_066e86fbdc3a_62 : Rule := ⟨.right, some "不出具省财政部门统一制发的罚款收据的", some "当事人", "拒绝缴纳罚款"⟩
theorem rule_066e86fbdc3a_62 (x : Request) :
    basis check_066e86fbdc3a_62 x = .entitled ↔ established check_066e86fbdc3a_62 x :=
  basis_iff check_066e86fbdc3a_62 x
example : tests check_066e86fbdc3a_62 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第三十二条（节选）　旅游经营者和旅游从业人员有权拒绝违法收费、摊派和检查；
主体权利行使
-/
def check_6b7d01b36648_32 : Rule := ⟨.right, none, some "旅游经营者和旅游从业人员", "拒绝违法收费、摊派和检查"⟩
theorem rule_6b7d01b36648_32 (x : Request) :
    basis check_6b7d01b36648_32 x = .entitled ↔ established check_6b7d01b36648_32 x :=
  basis_iff check_6b7d01b36648_32 x
example : tests check_6b7d01b36648_32 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第五十一条（节选）　涉及公共利益的，人民检察院有权提起公益诉讼。
条件权利行使
-/
def check_d6fcc620bbf9_51 : Rule := ⟨.right, some "涉及公共利益的", some "人民检察院", "提起公益诉讼"⟩
theorem rule_d6fcc620bbf9_51 (x : Request) :
    basis check_d6fcc620bbf9_51 x = .entitled ↔ established check_d6fcc620bbf9_51 x :=
  basis_iff check_d6fcc620bbf9_51 x
example : tests check_d6fcc620bbf9_51 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第二十六条（节选）　没有近亲属的，可以委托其他选民代写；
条件许可行为
-/
def check_a93a589f7836_26 : Rule := ⟨.may, some "没有近亲属的", none, "委托其他选民代写"⟩
theorem rule_a93a589f7836_26 (x : Request) :
    basis check_a93a589f7836_26 x = .allowed ↔ established check_a93a589f7836_26 x :=
  basis_iff check_a93a589f7836_26 x
example : tests check_a93a589f7836_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第二十八条（节选）　机关、团体、企业事业单位和其他组织可以参照执行。
主体许可行为
-/
def check_fe9300b3a859_28 : Rule := ⟨.may, none, some "机关、团体、企业事业单位和其他组织", "参照执行"⟩
theorem rule_fe9300b3a859_28 (x : Request) :
    basis check_fe9300b3a859_28 x = .allowed ↔ established check_fe9300b3a859_28 x :=
  basis_iff check_fe9300b3a859_28 x
example : tests check_fe9300b3a859_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第十五条（节选）　适龄人员不满30人的，可以跨村或者以乡（镇）为单位编组民兵。
条件许可行为
-/
def check_36f94840e319_15 : Rule := ⟨.may, some "适龄人员不满30人的", none, "跨村或者以乡（镇）为单位编组民兵"⟩
theorem rule_36f94840e319_15 (x : Request) :
    basis check_36f94840e319_15 x = .allowed ↔ established check_36f94840e319_15 x :=
  basis_iff check_36f94840e319_15 x
example : tests check_36f94840e319_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第十七条（节选）　县级以上人民政府交通运输主管部门、公安机关可以在货运源头单位比较集中区域的主要出入口加强对货物运输车辆超限超载的监督管理。
主体许可行为
-/
def check_673cae17021f_17 : Rule := ⟨.may, none, some "县级以上人民政府交通运输主管部门、公安机关", "在货运源头单位比较集中区域的主要出入口加强对货物运输车辆超限超载的监督管理"⟩
theorem rule_673cae17021f_17 (x : Request) :
    basis check_673cae17021f_17 x = .allowed ↔ established check_673cae17021f_17 x :=
  basis_iff check_673cae17021f_17 x
example : tests check_673cae17021f_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第二十七条（节选）　县级以上人民政府交通运输主管部门、公安机关可以在公路或者公路停车区和服务区对货物运输车辆开展流动检测。
主体许可行为
-/
def check_673cae17021f_27 : Rule := ⟨.may, none, some "县级以上人民政府交通运输主管部门、公安机关", "在公路或者公路停车区和服务区对货物运输车辆开展流动检测"⟩
theorem rule_673cae17021f_27 (x : Request) :
    basis check_673cae17021f_27 x = .allowed ↔ established check_673cae17021f_27 x :=
  basis_iff check_673cae17021f_27 x
example : tests check_673cae17021f_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第五十二条（节选）　消防救援机构可以委托依法设立的价格认定机构、资产评估机构对火灾直接财产损失进行认定或者评估。
主体许可行为
-/
def check_355d2b53d59e_52 : Rule := ⟨.may, none, some "消防救援机构", "委托依法设立的价格认定机构、资产评估机构对火灾直接财产损失进行认定或者评估"⟩
theorem rule_355d2b53d59e_52 (x : Request) :
    basis check_355d2b53d59e_52 x = .allowed ↔ established check_355d2b53d59e_52 x :=
  basis_iff check_355d2b53d59e_52 x
example : tests check_355d2b53d59e_52 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第十五条（节选）　市（州）或者县级人民政府可以向省人民政府林业草原主管部门提出列入省级重要湿地名录的申请。
主体许可行为
-/
def check_5b2da4494e73_15 : Rule := ⟨.may, none, some "市（州）或者县级人民政府", "向省人民政府林业草原主管部门提出列入省级重要湿地名录的申请"⟩
theorem rule_5b2da4494e73_15 (x : Request) :
    basis check_5b2da4494e73_15 x = .allowed ↔ established check_5b2da4494e73_15 x :=
  basis_iff check_5b2da4494e73_15 x
example : tests check_5b2da4494e73_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第二十二条（节选）　公民、法人或者其他组织对监测结果有异议的，可以向生态环境主管部门申请复核。
条件许可行为
-/
def check_78c568db1442_22 : Rule := ⟨.may, some "公民、法人或者其他组织对监测结果有异议的", none, "向生态环境主管部门申请复核"⟩
theorem rule_78c568db1442_22 (x : Request) :
    basis check_78c568db1442_22 x = .allowed ↔ established check_78c568db1442_22 x :=
  basis_iff check_78c568db1442_22 x
example : tests check_78c568db1442_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第四十二条（节选）　任何单位和个人对危及电梯安全行为或者发现电梯存在事故隐患的，有权向市场监督管理部门和有关单位投诉举报。
条件权利行使
-/
def check_f59bb485620d_42 : Rule := ⟨.right, some "任何单位和个人对危及电梯安全行为或者发现电梯存在事故隐患的", none, "向市场监督管理部门和有关单位投诉举报"⟩
theorem rule_f59bb485620d_42 (x : Request) :
    basis check_f59bb485620d_42 x = .entitled ↔ established check_f59bb485620d_42 x :=
  basis_iff check_f59bb485620d_42 x
example : tests check_f59bb485620d_42 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第二十八条（节选）　对捐赠款物用于社会科学普及事业或者投资建设社会科学普及场馆、设施的，可以享受相关优惠政策。
条件许可行为
-/
def check_5d4de8d3b67a_28 : Rule := ⟨.may, some "对捐赠款物用于社会科学普及事业或者投资建设社会科学普及场馆、设施的", none, "享受相关优惠政策"⟩
theorem rule_5d4de8d3b67a_28 (x : Request) :
    basis check_5d4de8d3b67a_28 x = .allowed ↔ established check_5d4de8d3b67a_28 x :=
  basis_iff check_5d4de8d3b67a_28 x
example : tests check_5d4de8d3b67a_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第四十八条（节选）　戒毒人员亲属对死亡原因有疑义的，可以委托有资质的机构进行鉴定。
条件许可行为
-/
def check_dc3f6704bba5_48 : Rule := ⟨.may, some "戒毒人员亲属对死亡原因有疑义的", none, "委托有资质的机构进行鉴定"⟩
theorem rule_dc3f6704bba5_48 (x : Request) :
    basis check_dc3f6704bba5_48 x = .allowed ↔ established check_dc3f6704bba5_48 x :=
  basis_iff check_dc3f6704bba5_48 x
example : tests check_dc3f6704bba5_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2a62d1a4cdf
原文节选
第二十一条（节选）　省人民政府统计机构可以对未履行防范和惩治统计造假、弄虚作假或者履行职责不到位的市、县级人民政府及其统计机构和有关部门负责人进行约谈。
主体许可行为
-/
def check_2cfdc4feda78_21 : Rule := ⟨.may, none, some "省人民政府统计机构", "对未履行防范和惩治统计造假、弄虚作假或者履行职责不到位的市、县级人民政府及其统计机构和有关部门负责人进行约谈"⟩
theorem rule_2cfdc4feda78_21 (x : Request) :
    basis check_2cfdc4feda78_21 x = .allowed ↔ established check_2cfdc4feda78_21 x :=
  basis_iff check_2cfdc4feda78_21 x
example : tests check_2cfdc4feda78_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第二十条（节选）　绿化面积达到规定指数要求的，可以开展多种经营活动。
条件许可行为
-/
def check_485e4db4bdc5_20 : Rule := ⟨.may, some "绿化面积达到规定指数要求的", none, "开展多种经营活动"⟩
theorem rule_485e4db4bdc5_20 (x : Request) :
    basis check_485e4db4bdc5_20 x = .allowed ↔ established check_485e4db4bdc5_20 x :=
  basis_iff check_485e4db4bdc5_20 x
example : tests check_485e4db4bdc5_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第二十二条（节选）　被处罚的单位和个人对不送达处罚决定书和不开具罚没处罚票据的，有权拒绝履行；
条件权利行使
-/
def check_0ae117306670_22 : Rule := ⟨.right, some "被处罚的单位和个人对不送达处罚决定书和不开具罚没处罚票据的", none, "拒绝履行"⟩
theorem rule_0ae117306670_22 (x : Request) :
    basis check_0ae117306670_22 x = .entitled ↔ established check_0ae117306670_22 x :=
  basis_iff check_0ae117306670_22 x
example : tests check_0ae117306670_22 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第十二条（节选）　不能亲自照料的，可以按照老年人的意愿委托他人或者养老机构等照料。
条件许可行为
-/
def check_c62b7ada4f1a_12 : Rule := ⟨.may, some "不能亲自照料的", none, "按照老年人的意愿委托他人或者养老机构等照料"⟩
theorem rule_c62b7ada4f1a_12 (x : Request) :
    basis check_c62b7ada4f1a_12 x = .allowed ↔ established check_c62b7ada4f1a_12 x :=
  basis_iff check_c62b7ada4f1a_12 x
example : tests check_c62b7ada4f1a_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe37ad830f0a
原文节选
第十六条（节选）　行政执法监督机构可以对本级行政执法机关之间涉及行政执法事项清单管理、案件管辖以及跨领域、跨区域行政执法等方面的争议进行协调；
主体许可行为
-/
def check_5b672b06cc6b_16 : Rule := ⟨.may, none, some "行政执法监督机构", "对本级行政执法机关之间涉及行政执法事项清单管理、案件管辖以及跨领域、跨区域行政执法等方面的争议进行协调"⟩
theorem rule_5b672b06cc6b_16 (x : Request) :
    basis check_5b672b06cc6b_16 x = .allowed ↔ established check_5b672b06cc6b_16 x :=
  basis_iff check_5b672b06cc6b_16 x
example : tests check_5b672b06cc6b_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b266cb995298c
原文节选
第十条（节选）　县级以上人民政府可以推动保险机构开展野生动物致害赔偿保险业务。
主体许可行为
-/
def check_3080f840915f_10 : Rule := ⟨.may, none, some "县级以上人民政府", "推动保险机构开展野生动物致害赔偿保险业务"⟩
theorem rule_3080f840915f_10 (x : Request) :
    basis check_3080f840915f_10 x = .allowed ↔ established check_3080f840915f_10 x :=
  basis_iff check_3080f840915f_10 x
example : tests check_3080f840915f_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第二十条（节选）　公民、法人和其他组织认为非物质文化遗产项目符合列入代表性项目名录条件的，可以向县级以上人民政府文化和旅游主管部门提出列入代表性项目名录的建议。
条件许可行为
-/
def check_5c83bb455641_20 : Rule := ⟨.may, some "公民、法人和其他组织认为非物质文化遗产项目符合列入代表性项目名录条件的", none, "向县级以上人民政府文化和旅游主管部门提出列入代表性项目名录的建议"⟩
theorem rule_5c83bb455641_20 (x : Request) :
    basis check_5c83bb455641_20 x = .allowed ↔ established check_5c83bb455641_20 x :=
  basis_iff check_5c83bb455641_20 x
example : tests check_5c83bb455641_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第五十三条（节选）　逾期未改正的，可以变更代表性项目保护单位。
条件许可行为
-/
def check_5c83bb455641_53 : Rule := ⟨.may, some "逾期未改正的", none, "变更代表性项目保护单位"⟩
theorem rule_5c83bb455641_53 (x : Request) :
    basis check_5c83bb455641_53 x = .allowed ↔ established check_5c83bb455641_53 x :=
  basis_iff check_5c83bb455641_53 x
example : tests check_5c83bb455641_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd36fcc119d4
原文节选
第二十三条（节选）　任何单位和个人有权举报非税收入征收管理中的违法行为。
主体权利行使
-/
def check_a90a90ede142_23 : Rule := ⟨.right, none, some "任何单位和个人", "举报非税收入征收管理中的违法行为"⟩
theorem rule_a90a90ede142_23 (x : Request) :
    basis check_a90a90ede142_23 x = .entitled ↔ established check_a90a90ede142_23 x :=
  basis_iff check_a90a90ede142_23 x
example : tests check_a90a90ede142_23 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第六条（节选）　县级以上人民代表大会及其常务委员会可以通过听取和审议政府专项工作报告、执法检查、视察、专题调研、专题询问、专题审议、质询、特定问题调查、规范性文件备案审查、预算联网监督和满意度测评等方式开展预算审查监督。
主体许可行为
-/
def check_0da8de37db15_6 : Rule := ⟨.may, none, some "县级以上人民代表大会及其常务委员会", "通过听取和审议政府专项工作报告、执法检查、视察、专题调研、专题询问、专题审议、质询、特定问题调查、规范性文件备案审查、预算联网监督和满意度测评等方式开展预算审查监督"⟩
theorem rule_0da8de37db15_6 (x : Request) :
    basis check_0da8de37db15_6 x = .allowed ↔ established check_0da8de37db15_6 x :=
  basis_iff check_0da8de37db15_6 x
example : tests check_0da8de37db15_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第二十七条（节选）　县级以上人民代表大会常务委员会可以听取和审议本级人民政府关于上述事项的专项工作报告。
主体许可行为
-/
def check_0da8de37db15_27 : Rule := ⟨.may, none, some "县级以上人民代表大会常务委员会", "听取和审议本级人民政府关于上述事项的专项工作报告"⟩
theorem rule_0da8de37db15_27 (x : Request) :
    basis check_0da8de37db15_27 x = .allowed ↔ established check_0da8de37db15_27 x :=
  basis_iff check_0da8de37db15_27 x
example : tests check_0da8de37db15_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第九条（节选）　各部门、各单位可以根据工作需要委托第三方机构参与事前绩效评估和绩效目标审核、绩效评价或者评价结果复核、绩效指标和标准体系制定、预算绩效管理相关课题研究等预算绩效管理工作。
主体许可行为
-/
def check_90d2ae39de53_9 : Rule := ⟨.may, none, some "各部门、各单位", "根据工作需要委托第三方机构参与事前绩效评估和绩效目标审核、绩效评价或者评价结果复核、绩效指标和标准体系制定、预算绩效管理相关课题研究等预算绩效管理工作"⟩
theorem rule_90d2ae39de53_9 (x : Request) :
    basis check_90d2ae39de53_9 x = .allowed ↔ established check_90d2ae39de53_9 x :=
  basis_iff check_90d2ae39de53_9 x
example : tests check_90d2ae39de53_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第八条（节选）　任何组织或者个人有权举报食品小作坊和食品摊贩生产经营活动中的违法行为。
主体权利行使
-/
def check_356f829d330f_8 : Rule := ⟨.right, none, some "任何组织或者个人", "举报食品小作坊和食品摊贩生产经营活动中的违法行为"⟩
theorem rule_356f829d330f_8 (x : Request) :
    basis check_356f829d330f_8 x = .entitled ↔ established check_356f829d330f_8 x :=
  basis_iff check_356f829d330f_8 x
example : tests check_356f829d330f_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
