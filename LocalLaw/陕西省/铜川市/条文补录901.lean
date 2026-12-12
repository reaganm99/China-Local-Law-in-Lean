import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第四十四条（节选）　市人民政府、市人民代表大会各专门委员会可以向市人民代表大会常务委员会提出市地方性法规解释要求或者提出相关法规案。
主体许可行为
-/
def check_75f8636c416e_44 : Rule := ⟨.may, none, some "市人民政府、市人民代表大会各专门委员会", "向市人民代表大会常务委员会提出市地方性法规解释要求或者提出相关法规案"⟩
theorem rule_75f8636c416e_44 (x : Request) :
    basis check_75f8636c416e_44 x = .allowed ↔ established check_75f8636c416e_44 x :=
  basis_iff check_75f8636c416e_44 x
example : tests check_75f8636c416e_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第七十三条（节选）　市人民代表大会常务委员会有权撤销市人民政府制定的不适当的规章。
主体权利行使
-/
def check_75f8636c416e_73 : Rule := ⟨.right, none, some "市人民代表大会常务委员会", "撤销市人民政府制定的不适当的规章"⟩
theorem rule_75f8636c416e_73 (x : Request) :
    basis check_75f8636c416e_73 x = .entitled ↔ established check_75f8636c416e_73 x :=
  basis_iff check_75f8636c416e_73 x
example : tests check_75f8636c416e_73 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第七十九条（节选）　市人民代表大会专门委员会、常务委员会工作委员会在审查中认为市人民政府规章的内容同宪法、法律、行政法规、省地方性法规或者市地方性法规相抵触或者存在合法性问题的，可以向市人民政府提出书面审查意见；
条件许可行为
-/
def check_75f8636c416e_79 : Rule := ⟨.may, some "市人民代表大会专门委员会、常务委员会工作委员会在审查中认为市人民政府规章的内容同宪法、法律、行政法规、省地方性法规或者市地方性法规相抵触或者存在合法性问题的", none, "向市人民政府提出书面审查意见"⟩
theorem rule_75f8636c416e_79 (x : Request) :
    basis check_75f8636c416e_79 x = .allowed ↔ established check_75f8636c416e_79 x :=
  basis_iff check_75f8636c416e_79 x
example : tests check_75f8636c416e_79 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第十六条（节选）　生态环境主管部门可以在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测；
主体许可行为
-/
def check_4b13ea9cd0e2_16 : Rule := ⟨.may, none, some "生态环境主管部门", "在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测"⟩
theorem rule_4b13ea9cd0e2_16 (x : Request) :
    basis check_4b13ea9cd0e2_16 x = .allowed ↔ established check_4b13ea9cd0e2_16 x :=
  basis_iff check_4b13ea9cd0e2_16 x
example : tests check_4b13ea9cd0e2_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第三十五条（节选）　劝阻无效的，可以报告街道办事处、乡镇人民政府处理。
条件许可行为
-/
def check_f20c5e627f87_35 : Rule := ⟨.may, some "劝阻无效的", none, "报告街道办事处、乡镇人民政府处理"⟩
theorem rule_f20c5e627f87_35 (x : Request) :
    basis check_f20c5e627f87_35 x = .allowed ↔ established check_f20c5e627f87_35 x :=
  basis_iff check_f20c5e627f87_35 x
example : tests check_f20c5e627f87_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第三十六条（节选）　市、区（县）精神文明建设工作机构可以会同有关部门采取适当形式对社会反响强烈、群众反映集中的不文明行为依法予以曝光。
主体许可行为
-/
def check_f20c5e627f87_36 : Rule := ⟨.may, none, some "市、区（县）精神文明建设工作机构", "会同有关部门采取适当形式对社会反响强烈、群众反映集中的不文明行为依法予以曝光"⟩
theorem rule_f20c5e627f87_36 (x : Request) :
    basis check_f20c5e627f87_36 x = .allowed ↔ established check_f20c5e627f87_36 x :=
  basis_iff check_f20c5e627f87_36 x
example : tests check_f20c5e627f87_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第三十八条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_a8855950f0cf_38 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_a8855950f0cf_38 (x : Request) :
    basis check_a8855950f0cf_38 x = .allowed ↔ established check_a8855950f0cf_38 x :=
  basis_iff check_a8855950f0cf_38 x
example : tests check_a8855950f0cf_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第三十九条（节选）　收集、运输单位发现所收集、运输的生活垃圾不符合分类标准的，可以要求生活垃圾分类投放管理责任人改正；
条件许可行为
-/
def check_b3e9e3a88205_39 : Rule := ⟨.may, some "收集、运输单位发现所收集、运输的生活垃圾不符合分类标准的", none, "要求生活垃圾分类投放管理责任人改正"⟩
theorem rule_b3e9e3a88205_39 (x : Request) :
    basis check_b3e9e3a88205_39 x = .allowed ↔ established check_b3e9e3a88205_39 x :=
  basis_iff check_b3e9e3a88205_39 x
example : tests check_b3e9e3a88205_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第四十二条（节选）　生活垃圾处理单位发现接收的生活垃圾不符合分类标准的，可以要求收集、运输单位改正；
条件许可行为
-/
def check_b3e9e3a88205_42 : Rule := ⟨.may, some "生活垃圾处理单位发现接收的生活垃圾不符合分类标准的", none, "要求收集、运输单位改正"⟩
theorem rule_b3e9e3a88205_42 (x : Request) :
    basis check_b3e9e3a88205_42 x = .allowed ↔ established check_b3e9e3a88205_42 x :=
  basis_iff check_b3e9e3a88205_42 x
example : tests check_b3e9e3a88205_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
