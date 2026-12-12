import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第二十二条（节选）　耕地、林地、湿地、水域等自然资源利用和各项建设，应当符合传统村落保护与利用规划的要求。
规划方案核对
-/
def check_d2db3588535e_22 : Rule := ⟨.planning, "耕地、林地、湿地、水域等自然资源利用和各项建设，", "符合", "传统村落保护与利用规划的要求", []⟩
theorem rule_d2db3588535e_22 (e : Evidence) :
    review check_d2db3588535e_22 e = .unmet ↔ gap check_d2db3588535e_22 e :=
  gap_iff check_d2db3588535e_22 e
example : tests check_d2db3588535e_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第二十三条（节选）　市场经营者通过网络平台销售食用农产品，应当遵守电子商务、食品安全等法律法规规定。
规定要求核对
-/
def check_f239a5ad7142_23 : Rule := ⟨.provisions, "市场经营者通过网络平台销售食用农产品，", "遵守", "电子商务、食品安全等法律法规规定", []⟩
theorem rule_f239a5ad7142_23 (e : Evidence) :
    review check_f239a5ad7142_23 e = .unmet ↔ gap check_f239a5ad7142_23 e :=
  gap_iff check_f239a5ad7142_23 e
example : tests check_f239a5ad7142_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第九条（节选）　独立建设的公共停车场应当符合国家、省、市有关建设标准和规范。
规定要求核对
-/
def check_845971afebf1_9 : Rule := ⟨.provisions, "独立建设的公共停车场", "符合", "国家、省、市有关建设标准和规范", []⟩
theorem rule_845971afebf1_9 (e : Evidence) :
    review check_845971afebf1_9 e = .unmet ↔ gap check_845971afebf1_9 e :=
  gap_iff check_845971afebf1_9 e
example : tests check_845971afebf1_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第十四条（节选）　建设停车楼、机械式立体停车场，应当符合用地、建设、经营等方面相关法律、法规要求和技术标准。
标准规范核对
-/
def check_845971afebf1_14 : Rule := ⟨.technical, "建设停车楼、机械式立体停车场，", "符合", "用地、建设、经营等方面相关法律、法规要求和技术标准", []⟩
theorem rule_845971afebf1_14 (e : Evidence) :
    review check_845971afebf1_14 e = .unmet ↔ gap check_845971afebf1_14 e :=
  gap_iff check_845971afebf1_14 e
example : tests check_845971afebf1_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文节选
第十七条（节选）　巴遗址遗迹的利用应当符合巴遗址遗迹保护规划，
规划方案核对
-/
def check_0938bb995836_17 : Rule := ⟨.planning, "巴遗址遗迹的利用", "符合", "巴遗址遗迹保护规划", []⟩
theorem rule_0938bb995836_17 (e : Evidence) :
    review check_0938bb995836_17 e = .unmet ↔ gap check_0938bb995836_17 e :=
  gap_iff check_0938bb995836_17 e
example : tests check_0938bb995836_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第十四条（节选）　临街建（构）筑物和其他设施外立面造型、装饰等应当符合城市容貌标准，
标准规范核对
-/
def check_efa1d446a626_14 : Rule := ⟨.technical, "临街建（构）筑物和其他设施外立面造型、装饰等", "符合", "城市容貌标准", []⟩
theorem rule_efa1d446a626_14 (e : Evidence) :
    review check_efa1d446a626_14 e = .unmet ↔ gap check_efa1d446a626_14 e :=
  gap_iff check_efa1d446a626_14 e
example : tests check_efa1d446a626_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第二十八条（节选）　物业服务应当遵循权责一致、合理诚信、质价相符、公平公开的原则。
并列原则核对
-/
def check_098003c0081d_28 : Rule := ⟨.principles, "物业服务", "遵循", "权责一致", ["合理诚信", "质价相符", "公平公开"]⟩
theorem rule_098003c0081d_28 (e : Evidence) :
    review check_098003c0081d_28 e = .unmet ↔ gap check_098003c0081d_28 e :=
  gap_iff check_098003c0081d_28 e
example : tests check_098003c0081d_28 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《达州市莲花湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
原文节选
第三条（节选）　莲花湖湿地保护应当坚持保护优先、严格管理、系统治理、科学修复、合理利用的原则。
并列原则核对
-/
def check_720f7a871de1_3 : Rule := ⟨.principles, "莲花湖湿地保护", "坚持", "保护优先", ["严格管理", "系统治理", "科学修复", "合理利用"]⟩
theorem rule_720f7a871de1_3 (e : Evidence) :
    review check_720f7a871de1_3 e = .unmet ↔ gap check_720f7a871de1_3 e :=
  gap_iff check_720f7a871de1_3 e
example : tests check_720f7a871de1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第四条（节选）　违法建设治理应当遵循源头防控、属地管理、分类处置、综合治理的原则。
并列原则核对
-/
def check_6ac9d1651f08_4 : Rule := ⟨.principles, "违法建设治理", "遵循", "源头防控", ["属地管理", "分类处置", "综合治理"]⟩
theorem rule_6ac9d1651f08_4 (e : Evidence) :
    review check_6ac9d1651f08_4 e = .unmet ↔ gap check_6ac9d1651f08_4 e :=
  gap_iff check_6ac9d1651f08_4 e
example : tests check_6ac9d1651f08_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第十二条（节选）　任何单位和个人都应当遵守经依法批准并公布的国土空间规划，
规划方案核对
-/
def check_6ac9d1651f08_12 : Rule := ⟨.planning, "任何单位和个人都", "遵守", "经依法批准并公布的国土空间规划", []⟩
theorem rule_6ac9d1651f08_12 (e : Evidence) :
    review check_6ac9d1651f08_12 e = .unmet ↔ gap check_6ac9d1651f08_12 e :=
  gap_iff check_6ac9d1651f08_12 e
example : tests check_6ac9d1651f08_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《达州市野生药用植物保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603
原文节选
第四条（节选）　野生药用植物保护与利用应当坚持生态优先、分类保护、合理利用、可持续发展的原则。
并列原则核对
-/
def check_545de03d9714_4 : Rule := ⟨.principles, "野生药用植物保护与利用", "坚持", "生态优先", ["分类保护", "合理利用", "可持续发展"]⟩
theorem rule_545de03d9714_4 (e : Evidence) :
    review check_545de03d9714_4 e = .unmet ↔ gap check_545de03d9714_4 e :=
  gap_iff check_545de03d9714_4 e
example : tests check_545de03d9714_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第二十二条（节选）　集中式地下水饮用水水源保护应当遵守法律、法规的相关规定。
规定要求核对
-/
def check_2e4ec1da35e5_22 : Rule := ⟨.provisions, "集中式地下水饮用水水源保护", "遵守", "法律、法规的相关规定", []⟩
theorem rule_2e4ec1da35e5_22 (e : Evidence) :
    review check_2e4ec1da35e5_22 e = .unmet ↔ gap check_2e4ec1da35e5_22 e :=
  gap_iff check_2e4ec1da35e5_22 e
example : tests check_2e4ec1da35e5_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
