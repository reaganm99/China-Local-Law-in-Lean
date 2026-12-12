import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第四十三条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_d623301e6458_43 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_d623301e6458_43 (x : Request) :
    basis check_d623301e6458_43 x = .allowed ↔ established check_d623301e6458_43 x :=
  basis_iff check_d623301e6458_43 x
example : tests check_d623301e6458_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第六十四条（节选）　有关专门委员会审议地方性法规案时，可以邀请常务委员会法制工作机构的有关人员和其他专门委员会组成人员列席会议。
条件许可行为
-/
def check_d623301e6458_64 : Rule := ⟨.may, some "有关专门委员会审议地方性法规案时", none, "邀请常务委员会法制工作机构的有关人员和其他专门委员会组成人员列席会议"⟩
theorem rule_d623301e6458_64 (x : Request) :
    basis check_d623301e6458_64 x = .allowed ↔ established check_d623301e6458_64 x :=
  basis_iff check_d623301e6458_64 x
example : tests check_d623301e6458_64 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第八十九条（节选）　市人民代表大会专门委员会、常务委员会工作机构在审查、研究中认为市人民政府制定的规章及规范性文件与宪法、法律、行政法规、本省省级地方性法规和本市地方性法规相抵触的，可以向制定机关提出书面审查意见、研究意见；
条件许可行为
-/
def check_d623301e6458_89 : Rule := ⟨.may, some "市人民代表大会专门委员会、常务委员会工作机构在审查、研究中认为市人民政府制定的规章及规范性文件与宪法、法律、行政法规、本省省级地方性法规和本市地方性法规相抵触的", none, "向制定机关提出书面审查意见、研究意见"⟩
theorem rule_d623301e6458_89 (x : Request) :
    basis check_d623301e6458_89 x = .allowed ↔ established check_d623301e6458_89 x :=
  basis_iff check_d623301e6458_89 x
example : tests check_d623301e6458_89 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第九十三条（节选）　市人民代表大会有关专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_d623301e6458_93 : Rule := ⟨.may, none, some "市人民代表大会有关专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中的有关规定进行立法后评估"⟩
theorem rule_d623301e6458_93 (x : Request) :
    basis check_d623301e6458_93 x = .allowed ↔ established check_d623301e6458_93 x :=
  basis_iff check_d623301e6458_93 x
example : tests check_d623301e6458_93 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文节选
第十条（节选）　任何单位和个人有权对违法处理建筑垃圾的行为进行劝阻和举报。
主体权利行使
-/
def check_0404b09ee550_10 : Rule := ⟨.right, none, some "任何单位和个人", "对违法处理建筑垃圾的行为进行劝阻和举报"⟩
theorem rule_0404b09ee550_10 (x : Request) :
    basis check_0404b09ee550_10 x = .entitled ↔ established check_0404b09ee550_10 x :=
  basis_iff check_0404b09ee550_10 x
example : tests check_0404b09ee550_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文节选
第三十条（节选）　不听劝阻或者制止无效的，可以拒绝提供服务或者将其劝离。
条件许可行为
-/
def check_eeaafe91fb3f_30 : Rule := ⟨.may, some "不听劝阻或者制止无效的", none, "拒绝提供服务或者将其劝离"⟩
theorem rule_eeaafe91fb3f_30 (x : Request) :
    basis check_eeaafe91fb3f_30 x = .allowed ↔ established check_eeaafe91fb3f_30 x :=
  basis_iff check_eeaafe91fb3f_30 x
example : tests check_eeaafe91fb3f_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
