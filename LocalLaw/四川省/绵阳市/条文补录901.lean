import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第三条（节选）　市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
主体许可行为
-/
def check_72594047bd5b_3 : Rule := ⟨.may, none, some "市人民代表大会及其常务委员会", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规"⟩
theorem rule_72594047bd5b_3 (x : Request) :
    basis check_72594047bd5b_3 x = .allowed ↔ established check_72594047bd5b_3 x :=
  basis_iff check_72594047bd5b_3 x
example : tests check_72594047bd5b_3 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第十二条（节选）　国家机关、社会组织、企业事业单位以及公民可以向市人民代表大会常务委员会提出制定、修改或者废止地方性法规的建议。
主体许可行为
-/
def check_72594047bd5b_12 : Rule := ⟨.may, none, some "国家机关、社会组织、企业事业单位以及公民", "向市人民代表大会常务委员会提出制定、修改或者废止地方性法规的建议"⟩
theorem rule_72594047bd5b_12 (x : Request) :
    basis check_72594047bd5b_12 x = .allowed ↔ established check_72594047bd5b_12 x :=
  basis_iff check_72594047bd5b_12 x
example : tests check_72594047bd5b_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第五十九条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织市人民代表大会代表、专家学者、执法部门或者委托第三方对地方性法规或者法规中的重要制度进行立法后评估。
主体许可行为
-/
def check_72594047bd5b_59 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织市人民代表大会代表、专家学者、执法部门或者委托第三方对地方性法规或者法规中的重要制度进行立法后评估"⟩
theorem rule_72594047bd5b_59 (x : Request) :
    basis check_72594047bd5b_59 x = .allowed ↔ established check_72594047bd5b_59 x :=
  basis_iff check_72594047bd5b_59 x
example : tests check_72594047bd5b_59 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第六十一条（节选）　市人民代表大会常务委员会可以选取高等院校、科研院所、行业协会等建立地方立法协作基地。
主体许可行为
-/
def check_72594047bd5b_61 : Rule := ⟨.may, none, some "市人民代表大会常务委员会", "选取高等院校、科研院所、行业协会等建立地方立法协作基地"⟩
theorem rule_72594047bd5b_61 (x : Request) :
    basis check_72594047bd5b_61 x = .allowed ↔ established check_72594047bd5b_61 x :=
  basis_iff check_72594047bd5b_61 x
example : tests check_72594047bd5b_61 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第十二条（节选）　任何单位和个人有权对违法养犬和不文明养犬行为进行劝阻、投诉和举报。
主体权利行使
-/
def check_f16a70cecd1a_12 : Rule := ⟨.right, none, some "任何单位和个人", "对违法养犬和不文明养犬行为进行劝阻、投诉和举报"⟩
theorem rule_f16a70cecd1a_12 (x : Request) :
    basis check_f16a70cecd1a_12 x = .entitled ↔ established check_f16a70cecd1a_12 x :=
  basis_iff check_f16a70cecd1a_12 x
example : tests check_f16a70cecd1a_12 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第三十七条（节选）　单位和个人发现无主犬、遗失犬、遗弃犬的，可以将其送至收容留检场所或者告知公安机关。
条件许可行为
-/
def check_f16a70cecd1a_37 : Rule := ⟨.may, some "单位和个人发现无主犬、遗失犬、遗弃犬的", none, "将其送至收容留检场所或者告知公安机关"⟩
theorem rule_f16a70cecd1a_37 (x : Request) :
    basis check_f16a70cecd1a_37 x = .allowed ↔ established check_f16a70cecd1a_37 x :=
  basis_iff check_f16a70cecd1a_37 x
example : tests check_f16a70cecd1a_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第四十条（节选）　公安机关可以根据管理需要委托有关行业协会、动物保护组织、志愿服务组织等依法开展犬只收容、领养工作。
主体许可行为
-/
def check_f16a70cecd1a_40 : Rule := ⟨.may, none, some "公安机关", "根据管理需要委托有关行业协会、动物保护组织、志愿服务组织等依法开展犬只收容、领养工作"⟩
theorem rule_f16a70cecd1a_40 (x : Request) :
    basis check_f16a70cecd1a_40 x = .allowed ↔ established check_f16a70cecd1a_40 x :=
  basis_iff check_f16a70cecd1a_40 x
example : tests check_f16a70cecd1a_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第二十九条（节选）　历史建筑保护责任人确不具备维护修缮历史建筑能力的，市、县（市、区）人民政府可以采取腾迁、置换、收购或者其他方式依法予以保护。
条件许可行为
-/
def check_08d775fd3901_29 : Rule := ⟨.may, some "历史建筑保护责任人确不具备维护修缮历史建筑能力的", some "市、县（市、区）人民政府", "采取腾迁、置换、收购或者其他方式依法予以保护"⟩
theorem rule_08d775fd3901_29 (x : Request) :
    basis check_08d775fd3901_29 x = .allowed ↔ established check_08d775fd3901_29 x :=
  basis_iff check_08d775fd3901_29 x
example : tests check_08d775fd3901_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文节选
第三十二条（节选）　对不听劝阻的，可以向城市管理执法部门报告。
条件许可行为
-/
def check_cf3157517ad5_32 : Rule := ⟨.may, some "对不听劝阻的", none, "向城市管理执法部门报告"⟩
theorem rule_cf3157517ad5_32 (x : Request) :
    basis check_cf3157517ad5_32 x = .allowed ↔ established check_cf3157517ad5_32 x :=
  basis_iff check_cf3157517ad5_32 x
example : tests check_cf3157517ad5_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第三十二条（节选）　不听劝阻或者制止无效的，可以拒绝提供服务。
条件许可行为
-/
def check_b44bda08991f_32 : Rule := ⟨.may, some "不听劝阻或者制止无效的", none, "拒绝提供服务"⟩
theorem rule_b44bda08991f_32 (x : Request) :
    basis check_b44bda08991f_32 x = .allowed ↔ established check_b44bda08991f_32 x :=
  basis_iff check_b44bda08991f_32 x
example : tests check_b44bda08991f_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第十四条（节选）　会议召开时，街道办事处（乡镇人民政府）和居（村）民委员会可以派员参与指导。
条件许可行为
-/
def check_f64256987074_14 : Rule := ⟨.may, some "会议召开时", some "街道办事处（乡镇人民政府）和居（村）民委员会", "派员参与指导"⟩
theorem rule_f64256987074_14 (x : Request) :
    basis check_f64256987074_14 x = .allowed ↔ established check_f64256987074_14 x :=
  basis_iff check_f64256987074_14 x
example : tests check_f64256987074_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第二十四条（节选）　业主违反约定逾期不支付物业费的，物业服务人可以催告其在合理期限内支付；
条件许可行为
-/
def check_f64256987074_24 : Rule := ⟨.may, some "业主违反约定逾期不支付物业费的", some "物业服务人", "催告其在合理期限内支付"⟩
theorem rule_f64256987074_24 (x : Request) :
    basis check_f64256987074_24 x = .allowed ↔ established check_f64256987074_24 x :=
  basis_iff check_f64256987074_24 x
example : tests check_f64256987074_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
