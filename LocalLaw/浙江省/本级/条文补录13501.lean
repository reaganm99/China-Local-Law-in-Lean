import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第四十一条（节选）　提名的候选人数超过前款规定差额的，由主席团将全部候选人名单提交全体代表酝酿、讨论，根据多数代表的意见，确定正式候选人名单。
转引依据与办理记录
-/
def check_c378060d1ceb_41 : Rule :=
  ⟨"提名的候选人数超过前款规定差额的，由主席团将全部候选人名单提交全体代表酝酿、讨论，", "多数代表的意见", "确定正式候选人名单", .direct⟩
theorem rule_c378060d1ceb_41 (e : Evidence) :
    documented check_c378060d1ceb_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_c378060d1ceb_41.matter = .yes ∧
      e.identified check_c378060d1ceb_41.basis = .yes ∧ e.fits check_c378060d1ceb_41.matter check_c378060d1ceb_41.basis = .yes ∧
      condition check_c378060d1ceb_41.mode e = true ∧ e.performed check_c378060d1ceb_41.basis check_c378060d1ceb_41.action = .yes :=
  documented_iff check_c378060d1ceb_41 e
example : tests check_c378060d1ceb_41 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第十一条（节选）　有关部门和单位应当采取措施，完善相关信息系统，按照国家和省有关规定，依法为华侨办理前款规定的事项。
转引依据与办理记录
-/
def check_eeb3a9097f59_11 : Rule :=
  ⟨"有关部门和单位应当采取措施，完善相关信息系统，", "国家和省有关规定", "依法为华侨办理前款规定的事项", .direct⟩
theorem rule_eeb3a9097f59_11 (e : Evidence) :
    documented check_eeb3a9097f59_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_eeb3a9097f59_11.matter = .yes ∧
      e.identified check_eeb3a9097f59_11.basis = .yes ∧ e.fits check_eeb3a9097f59_11.matter check_eeb3a9097f59_11.basis = .yes ∧
      condition check_eeb3a9097f59_11.mode e = true ∧ e.performed check_eeb3a9097f59_11.basis check_eeb3a9097f59_11.action = .yes :=
  documented_iff check_eeb3a9097f59_11 e
example : tests check_eeb3a9097f59_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第三十五条（节选）　机动车排气污染的防治，依照《中华人民共和国生态环境法典》《浙江省机动车排气污染防治条例》等法律、法规执行。
转引依据与办理记录
-/
def check_54f0da2e9810_35 : Rule :=
  ⟨"机动车排气污染的防治，", "《中华人民共和国生态环境法典》《浙江省机动车排气污染防治条例》等法律、法规", "执行", .direct⟩
theorem rule_54f0da2e9810_35 (e : Evidence) :
    documented check_54f0da2e9810_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_54f0da2e9810_35.matter = .yes ∧
      e.identified check_54f0da2e9810_35.basis = .yes ∧ e.fits check_54f0da2e9810_35.matter check_54f0da2e9810_35.basis = .yes ∧
      condition check_54f0da2e9810_35.mode e = true ∧ e.performed check_54f0da2e9810_35.basis check_54f0da2e9810_35.action = .yes :=
  documented_iff check_54f0da2e9810_35 e
example : tests check_54f0da2e9810_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第二十五条（节选）　失业人员在领取失业保险金期间死亡的，参照当地在职职工丧葬补助抚恤标准，向其遗属发给一次性丧葬补助金和抚恤金，其当月未领取的失业保险金由其遗属领取。
参照依据与可比性记录
-/
def check_42b2993ab379_25 : Rule :=
  ⟨"失业人员在领取失业保险金期间死亡的，", "当地在职职工丧葬补助抚恤标准", "向其遗属发给一次性丧葬补助金和抚恤金，其当月未领取的失业保险金由其遗属领取", .reference⟩
theorem rule_42b2993ab379_25 (e : Evidence) :
    documented check_42b2993ab379_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_42b2993ab379_25.matter = .yes ∧
      e.identified check_42b2993ab379_25.basis = .yes ∧ e.fits check_42b2993ab379_25.matter check_42b2993ab379_25.basis = .yes ∧
      condition check_42b2993ab379_25.mode e = true ∧ e.performed check_42b2993ab379_25.basis check_42b2993ab379_25.action = .yes :=
  documented_iff check_42b2993ab379_25 e
example : tests check_42b2993ab379_25 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第二十五条（节选）　设区的市、县（市、区）人民政府根据国家和省有关规定，对在慈善事业发展中做出突出贡献的自然人、法人和非法人组织给予表彰。
转引依据与办理记录
-/
def check_1d33ab4920b9_25 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "国家和省有关规定", "对在慈善事业发展中做出突出贡献的自然人、法人和非法人组织给予表彰", .direct⟩
theorem rule_1d33ab4920b9_25 (e : Evidence) :
    documented check_1d33ab4920b9_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_1d33ab4920b9_25.matter = .yes ∧
      e.identified check_1d33ab4920b9_25.basis = .yes ∧ e.fits check_1d33ab4920b9_25.matter check_1d33ab4920b9_25.basis = .yes ∧
      condition check_1d33ab4920b9_25.mode e = true ∧ e.performed check_1d33ab4920b9_25.basis check_1d33ab4920b9_25.action = .yes :=
  documented_iff check_1d33ab4920b9_25 e
example : tests check_1d33ab4920b9_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第二十七条（节选）　村级重大事务的决策，按照省有关村级组织工作规则规定的程序进行。
转引依据与办理记录
-/
def check_d911870738d1_27 : Rule :=
  ⟨"村级重大事务的决策，", "省有关村级组织工作规则规定的程序", "进行", .direct⟩
theorem rule_d911870738d1_27 (e : Evidence) :
    documented check_d911870738d1_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_d911870738d1_27.matter = .yes ∧
      e.identified check_d911870738d1_27.basis = .yes ∧ e.fits check_d911870738d1_27.matter check_d911870738d1_27.basis = .yes ∧
      condition check_d911870738d1_27.mode e = true ∧ e.performed check_d911870738d1_27.basis check_d911870738d1_27.action = .yes :=
  documented_iff check_d911870738d1_27 e
example : tests check_d911870738d1_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第四条（节选）　各级工会组织依据《中华人民共和国工会法》和《浙江省实施〈中华人民共和国工会法〉办法》等法律、法规对矿山安全工作实施群众监督，维护职工合法权益。
转引依据与办理记录
-/
def check_faaa796157c7_4 : Rule :=
  ⟨"各级工会组织", "《中华人民共和国工会法》和《浙江省实施〈中华人民共和国工会法〉办法》等法律、法规", "对矿山安全工作实施群众监督，维护职工合法权益", .direct⟩
theorem rule_faaa796157c7_4 (e : Evidence) :
    documented check_faaa796157c7_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_faaa796157c7_4.matter = .yes ∧
      e.identified check_faaa796157c7_4.basis = .yes ∧ e.fits check_faaa796157c7_4.matter check_faaa796157c7_4.basis = .yes ∧
      condition check_faaa796157c7_4.mode e = true ∧ e.performed check_faaa796157c7_4.basis check_faaa796157c7_4.action = .yes :=
  documented_iff check_faaa796157c7_4 e
example : tests check_faaa796157c7_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第三十六条（节选）　违反本条例规定的行为，按照有关法律、法规的规定予以处理。
转引依据与办理记录
-/
def check_9333a2f21fd9_36 : Rule :=
  ⟨"违反本条例规定的行为，", "有关法律、法规的规定", "予以处理", .direct⟩
theorem rule_9333a2f21fd9_36 (e : Evidence) :
    documented check_9333a2f21fd9_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_9333a2f21fd9_36.matter = .yes ∧
      e.identified check_9333a2f21fd9_36.basis = .yes ∧ e.fits check_9333a2f21fd9_36.matter check_9333a2f21fd9_36.basis = .yes ∧
      condition check_9333a2f21fd9_36.mode e = true ∧ e.performed check_9333a2f21fd9_36.basis check_9333a2f21fd9_36.action = .yes :=
  documented_iff check_9333a2f21fd9_36 e
example : tests check_9333a2f21fd9_36 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第七条（节选）　工商业联合会按照法律、法规和章程规定，发挥政府和民营企业间桥梁纽带作用，联系和服务民营企业，协助政府开展服务和指导工作，探索建立适应民营企业发展需要的服务载体和机制，反映民营企业合理诉求，依法维护民营企业及其经营管理者合法权益。
转引依据与办理记录
-/
def check_e1daa62f07b2_7 : Rule :=
  ⟨"工商业联合会", "法律、法规和章程规定", "发挥政府和民营企业间桥梁纽带作用，联系和服务民营企业，协助政府开展服务和指导工作，探索建立适应民营企业发展需要的服务载体和机制，反映民营企业合理诉求，依法维护民营企业及其经营管理者合法权益", .direct⟩
theorem rule_e1daa62f07b2_7 (e : Evidence) :
    documented check_e1daa62f07b2_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_e1daa62f07b2_7.matter = .yes ∧
      e.identified check_e1daa62f07b2_7.basis = .yes ∧ e.fits check_e1daa62f07b2_7.matter check_e1daa62f07b2_7.basis = .yes ∧
      condition check_e1daa62f07b2_7.mode e = true ∧ e.performed check_e1daa62f07b2_7.basis check_e1daa62f07b2_7.action = .yes :=
  documented_iff check_e1daa62f07b2_7 e
example : tests check_e1daa62f07b2_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第三条（节选）　县级以上红十字会是中国红十字会的地方组织，是从事人道主义工作的社会救助团体，在中国共产党的领导下，依照法律、法规和中国红十字会章程开展工作。
转引依据与办理记录
-/
def check_2f95ac4c9517_3 : Rule :=
  ⟨"县级以上红十字会是中国红十字会的地方组织，是从事人道主义工作的社会救助团体，在中国共产党的领导下，", "法律、法规和中国红十字会章程", "开展工作", .direct⟩
theorem rule_2f95ac4c9517_3 (e : Evidence) :
    documented check_2f95ac4c9517_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_2f95ac4c9517_3.matter = .yes ∧
      e.identified check_2f95ac4c9517_3.basis = .yes ∧ e.fits check_2f95ac4c9517_3.matter check_2f95ac4c9517_3.basis = .yes ∧
      condition check_2f95ac4c9517_3.mode e = true ∧ e.performed check_2f95ac4c9517_3.basis check_2f95ac4c9517_3.action = .yes :=
  documented_iff check_2f95ac4c9517_3 e
example : tests check_2f95ac4c9517_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第五十一条（节选）　鼓励民用建筑以外的其他建筑，按照绿色建筑的技术要求进行建设。
转引依据与办理记录
-/
def check_1084ab218d70_51 : Rule :=
  ⟨"鼓励民用建筑以外的其他建筑，", "绿色建筑的技术要求", "进行建设", .direct⟩
theorem rule_1084ab218d70_51 (e : Evidence) :
    documented check_1084ab218d70_51 e = true ↔ e.sameVersion = true ∧ e.inScope check_1084ab218d70_51.matter = .yes ∧
      e.identified check_1084ab218d70_51.basis = .yes ∧ e.fits check_1084ab218d70_51.matter check_1084ab218d70_51.basis = .yes ∧
      condition check_1084ab218d70_51.mode e = true ∧ e.performed check_1084ab218d70_51.basis check_1084ab218d70_51.action = .yes :=
  documented_iff check_1084ab218d70_51 e
example : tests check_1084ab218d70_51 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文节选
第十三条（节选）　乡村违法建筑应当改正、拆除的情形，由设区的市或者县（市）人民政府根据国土空间规划法律、法规和国家有关规定作出具体规定，并向社会公布。
转引依据与办理记录
-/
def check_da4b94333363_13 : Rule :=
  ⟨"乡村违法建筑应当改正、拆除的情形，由设区的市或者县（市）人民政府", "国土空间规划法律、法规和国家有关规定", "作出具体规定，并向社会公布", .direct⟩
theorem rule_da4b94333363_13 (e : Evidence) :
    documented check_da4b94333363_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_da4b94333363_13.matter = .yes ∧
      e.identified check_da4b94333363_13.basis = .yes ∧ e.fits check_da4b94333363_13.matter check_da4b94333363_13.basis = .yes ∧
      condition check_da4b94333363_13.mode e = true ∧ e.performed check_da4b94333363_13.basis check_da4b94333363_13.action = .yes :=
  documented_iff check_da4b94333363_13 e
example : tests check_da4b94333363_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
