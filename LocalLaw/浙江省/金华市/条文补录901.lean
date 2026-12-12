import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文节选
第七条（节选）　任何单位和个人有权阻止和举报违法养犬行为。
主体权利行使
-/
def check_4b009fa80391_7 : Rule := ⟨.right, none, some "任何单位和个人", "阻止和举报违法养犬行为"⟩
theorem rule_4b009fa80391_7 (x : Request) :
    basis check_4b009fa80391_7 x = .entitled ↔ established check_4b009fa80391_7 x :=
  basis_iff check_4b009fa80391_7 x
example : tests check_4b009fa80391_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文节选
第十七条（节选）　市、县（市、区）人民政府可以根据管理实际需要具体划定并公布犬只禁入区域。
主体许可行为
-/
def check_4b009fa80391_17 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "根据管理实际需要具体划定并公布犬只禁入区域"⟩
theorem rule_4b009fa80391_17 (x : Request) :
    basis check_4b009fa80391_17 x = .allowed ↔ established check_4b009fa80391_17 x :=
  basis_iff check_4b009fa80391_17 x
example : tests check_4b009fa80391_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《金华市农村生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421
原文节选
第十八条（节选）　垃圾分拣员或者垃圾收集、运输经营者发现生活垃圾投放不符合初步分类要求的，可以劝导投放人进行分拣；
条件许可行为
-/
def check_d597e9f794cd_18 : Rule := ⟨.may, some "垃圾分拣员或者垃圾收集、运输经营者发现生活垃圾投放不符合初步分类要求的", none, "劝导投放人进行分拣"⟩
theorem rule_d597e9f794cd_18 (x : Request) :
    basis check_d597e9f794cd_18 x = .allowed ↔ established check_d597e9f794cd_18 x :=
  basis_iff check_d597e9f794cd_18 x
example : tests check_d597e9f794cd_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第二十六条（节选）　如果主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_9b09218cc756_26 : Rule := ⟨.may, some "如果主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_9b09218cc756_26 (x : Request) :
    basis check_9b09218cc756_26 x = .allowed ↔ established check_9b09218cc756_26 x :=
  basis_iff check_9b09218cc756_26 x
example : tests check_9b09218cc756_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第四十七条（节选）　市人民代表大会及其常务委员会在举行会议审议表决地方性法规草案前，可以将该地方性法规草案修改稿报送省人民代表大会常务委员会法制工作委员会征求意见。
条件许可行为
-/
def check_9b09218cc756_47 : Rule := ⟨.may, some "市人民代表大会及其常务委员会在举行会议审议表决地方性法规草案前", none, "将该地方性法规草案修改稿报送省人民代表大会常务委员会法制工作委员会征求意见"⟩
theorem rule_9b09218cc756_47 (x : Request) :
    basis check_9b09218cc756_47 x = .allowed ↔ established check_9b09218cc756_47 x :=
  basis_iff check_9b09218cc756_47 x
example : tests check_9b09218cc756_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第六十七条（节选）　市人民代表大会的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_9b09218cc756_67 : Rule := ⟨.may, none, some "市人民代表大会的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_9b09218cc756_67 (x : Request) :
    basis check_9b09218cc756_67 x = .allowed ↔ established check_9b09218cc756_67 x :=
  basis_iff check_9b09218cc756_67 x
example : tests check_9b09218cc756_67 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第六条（节选）　捐资、认建、认养单位或者个人可以享有相应城市绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_76c62f684cd1_6 : Rule := ⟨.may, none, some "捐资、认建、认养单位或者个人", "享有相应城市绿地、树木一定期限的冠名权"⟩
theorem rule_76c62f684cd1_6 (x : Request) :
    basis check_76c62f684cd1_6 x = .allowed ↔ established check_76c62f684cd1_6 x :=
  basis_iff check_76c62f684cd1_6 x
example : tests check_76c62f684cd1_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第二十一条（节选）　实行物业管理或者业主自行管理的，可以依法委托物业服务企业、业主委员会进行养护管理；
条件许可行为
-/
def check_76c62f684cd1_21 : Rule := ⟨.may, some "实行物业管理或者业主自行管理的", none, "依法委托物业服务企业、业主委员会进行养护管理"⟩
theorem rule_76c62f684cd1_21 (x : Request) :
    basis check_76c62f684cd1_21 x = .allowed ↔ established check_76c62f684cd1_21 x :=
  basis_iff check_76c62f684cd1_21 x
example : tests check_76c62f684cd1_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
原文节选
第九条（节选）　任何单位和个人有权对污染大气环境的行为进行举报。
主体权利行使
-/
def check_ff0cf2901f4f_9 : Rule := ⟨.right, none, some "任何单位和个人", "对污染大气环境的行为进行举报"⟩
theorem rule_ff0cf2901f4f_9 (x : Request) :
    basis check_ff0cf2901f4f_9 x = .entitled ↔ established check_ff0cf2901f4f_9 x :=
  basis_iff check_ff0cf2901f4f_9 x
example : tests check_ff0cf2901f4f_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《金华市无偿施救规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a60170603a4
原文节选
第三条（节选）　发现人身、财产遭遇危险时，可以拨打120、119、110等电话或者采取其他方式进行求救。
条件许可行为
-/
def check_e03528d0807d_3 : Rule := ⟨.may, some "发现人身、财产遭遇危险时", none, "拨打120、119、110等电话或者采取其他方式进行求救"⟩
theorem rule_e03528d0807d_3 (x : Request) :
    basis check_e03528d0807d_3 x = .allowed ↔ established check_e03528d0807d_3 x :=
  basis_iff check_e03528d0807d_3 x
example : tests check_e03528d0807d_3 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
原文节选
第十四条（节选）　建设单位可以根据项目特点因地制宜开展海绵城市建设。
主体许可行为
-/
def check_bc4afa78558e_14 : Rule := ⟨.may, none, some "建设单位", "根据项目特点因地制宜开展海绵城市建设"⟩
theorem rule_bc4afa78558e_14 (x : Request) :
    basis check_bc4afa78558e_14 x = .allowed ↔ established check_bc4afa78558e_14 x :=
  basis_iff check_bc4afa78558e_14 x
example : tests check_bc4afa78558e_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第三十二条（节选）　街道办事处、乡（镇）人民政府可以组织居（村）民委员会、业主委员会、业主代表等对物业服务人进行服务质量评价。
主体许可行为
-/
def check_9d30557dfcb1_32 : Rule := ⟨.may, none, some "街道办事处、乡（镇）人民政府", "组织居（村）民委员会、业主委员会、业主代表等对物业服务人进行服务质量评价"⟩
theorem rule_9d30557dfcb1_32 (x : Request) :
    basis check_9d30557dfcb1_32 x = .allowed ↔ established check_9d30557dfcb1_32 x :=
  basis_iff check_9d30557dfcb1_32 x
example : tests check_9d30557dfcb1_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
原文节选
第二十二条（节选）　不可移动红色资源实行免费开放的，市、县（市、区）人民政府可以给予适当经费补助。
条件许可行为
-/
def check_c75a32c3a4b7_22 : Rule := ⟨.may, some "不可移动红色资源实行免费开放的", some "市、县（市、区）人民政府", "给予适当经费补助"⟩
theorem rule_c75a32c3a4b7_22 (x : Request) :
    basis check_c75a32c3a4b7_22 x = .allowed ↔ established check_c75a32c3a4b7_22 x :=
  basis_iff check_c75a32c3a4b7_22 x
example : tests check_c75a32c3a4b7_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
