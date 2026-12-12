import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第十条（节选）　任何单位和个人有权对九洲江流域水质保护监督管理部门及其工作人员不依法履行职责的行为向其上级机关或者监察机关举报。
主体权利行使
-/
def check_5958eb69a7e1_10 : Rule := ⟨.right, none, some "任何单位和个人", "对九洲江流域水质保护监督管理部门及其工作人员不依法履行职责的行为向其上级机关或者监察机关举报"⟩
theorem rule_5958eb69a7e1_10 (x : Request) :
    basis check_5958eb69a7e1_10 x = .entitled ↔ established check_5958eb69a7e1_10 x :=
  basis_iff check_5958eb69a7e1_10 x
example : tests check_5958eb69a7e1_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第十一条（节选）　任何单位和个人有权对损害、破坏市容和环境卫生的行为进行劝阻、投诉和举报。
主体权利行使
-/
def check_cd9587d1fa35_11 : Rule := ⟨.right, none, some "任何单位和个人", "对损害、破坏市容和环境卫生的行为进行劝阻、投诉和举报"⟩
theorem rule_cd9587d1fa35_11 (x : Request) :
    basis check_cd9587d1fa35_11 x = .entitled ↔ established check_cd9587d1fa35_11 x :=
  basis_iff check_cd9587d1fa35_11 x
example : tests check_cd9587d1fa35_11 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《玉林市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196
原文节选
第二十条（节选）　市、县（市、区）人民政府可以按照国家和自治区有关规定对在法治乡村建设工作中作出突出贡献的集体和个人给予表彰和奖励。
主体许可行为
-/
def check_64aa5dbb1016_20 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "按照国家和自治区有关规定对在法治乡村建设工作中作出突出贡献的集体和个人给予表彰和奖励"⟩
theorem rule_64aa5dbb1016_20 (x : Request) :
    basis check_64aa5dbb1016_20 x = .allowed ↔ established check_64aa5dbb1016_20 x :=
  basis_iff check_64aa5dbb1016_20 x
example : tests check_64aa5dbb1016_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《玉林市禁止生产销售使用含磷洗涤用品条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d0b2af157fb8
原文节选
第十一条（节选）　任何单位和个人发现有生产、销售和使用含磷洗涤用品行为的，有权向有关部门举报。
条件权利行使
-/
def check_52205bd049f5_11 : Rule := ⟨.right, some "任何单位和个人发现有生产、销售和使用含磷洗涤用品行为的", none, "向有关部门举报"⟩
theorem rule_52205bd049f5_11 (x : Request) :
    basis check_52205bd049f5_11 x = .entitled ↔ established check_52205bd049f5_11 x :=
  basis_iff check_52205bd049f5_11 x
example : tests check_52205bd049f5_11 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第六十八条（节选）　国家机关、社会团体、企业事业组织和公民认为市人民政府规章同宪法、法律、行政法规和自治区、市地方性法规相抵触的，可以向本级人民代表大会常务委员会或者自治区人民代表大会常务委员会书面提出进行审查的要求或者建议。
条件许可行为
-/
def check_ff8c0b74d175_68 : Rule := ⟨.may, some "国家机关、社会团体、企业事业组织和公民认为市人民政府规章同宪法、法律、行政法规和自治区、市地方性法规相抵触的", none, "向本级人民代表大会常务委员会或者自治区人民代表大会常务委员会书面提出进行审查的要求或者建议"⟩
theorem rule_ff8c0b74d175_68 (x : Request) :
    basis check_ff8c0b74d175_68 x = .allowed ↔ established check_ff8c0b74d175_68 x :=
  basis_iff check_ff8c0b74d175_68 x
example : tests check_ff8c0b74d175_68 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第六十九条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作机构经审查认为市人民政府规章同宪法、法律、行政法规和自治区、市地方性法规相抵触的，可以与市人民政府沟通或者向市人民政府提出书面审查意见；
条件许可行为
-/
def check_ff8c0b74d175_69 : Rule := ⟨.may, some "市人民代表大会有关的专门委员会、常务委员会法制工作机构经审查认为市人民政府规章同宪法、法律、行政法规和自治区、市地方性法规相抵触的", none, "与市人民政府沟通或者向市人民政府提出书面审查意见"⟩
theorem rule_ff8c0b74d175_69 (x : Request) :
    basis check_ff8c0b74d175_69 x = .allowed ↔ established check_ff8c0b74d175_69 x :=
  basis_iff check_ff8c0b74d175_69 x
example : tests check_ff8c0b74d175_69 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第七十一条（节选）　市人民代表大会常务委员会有权撤销市人民政府制定的不适当的规章。
主体权利行使
-/
def check_ff8c0b74d175_71 : Rule := ⟨.right, none, some "市人民代表大会常务委员会", "撤销市人民政府制定的不适当的规章"⟩
theorem rule_ff8c0b74d175_71 (x : Request) :
    basis check_ff8c0b74d175_71 x = .entitled ↔ established check_ff8c0b74d175_71 x :=
  basis_iff check_ff8c0b74d175_71 x
example : tests check_ff8c0b74d175_71 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第七十七条（节选）　市人民代表大会有关的专门委员会、常务委员会有关工作机构可以组织对有关法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_ff8c0b74d175_77 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会有关工作机构", "组织对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_ff8c0b74d175_77 (x : Request) :
    basis check_ff8c0b74d175_77 x = .allowed ↔ established check_ff8c0b74d175_77 x :=
  basis_iff check_ff8c0b74d175_77 x
example : tests check_ff8c0b74d175_77 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
