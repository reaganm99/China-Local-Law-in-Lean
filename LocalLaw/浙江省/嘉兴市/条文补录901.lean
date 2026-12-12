import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文节选
第十八条（节选）　履行职责不到位的，其所代表的业主可以决定终止其代表职务。
条件许可行为
-/
def check_1a4ffbbdf7ea_18 : Rule := ⟨.may, some "履行职责不到位的", some "其所代表的业主", "决定终止其代表职务"⟩
theorem rule_1a4ffbbdf7ea_18 (x : Request) :
    basis check_1a4ffbbdf7ea_18 x = .allowed ↔ established check_1a4ffbbdf7ea_18 x :=
  basis_iff check_1a4ffbbdf7ea_18 x
example : tests check_1a4ffbbdf7ea_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第二十六条（节选）　主任会议认为市人民政府、市人民代表大会各专门委员会提出的地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_75f964af02f9_26 : Rule := ⟨.may, some "主任会议认为市人民政府、市人民代表大会各专门委员会提出的地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_75f964af02f9_26 (x : Request) :
    basis check_75f964af02f9_26 x = .allowed ↔ established check_75f964af02f9_26 x :=
  basis_iff check_75f964af02f9_26 x
example : tests check_75f964af02f9_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第五十七条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_75f964af02f9_57 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_75f964af02f9_57 (x : Request) :
    basis check_75f964af02f9_57 x = .allowed ↔ established check_75f964af02f9_57 x :=
  basis_iff check_75f964af02f9_57 x
example : tests check_75f964af02f9_57 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《嘉兴市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381
原文节选
第九条（节选）　未履行业务指导培训、经费保障或者工作监督等职责的，网格化服务管理主管部门可以对相关事项作退出处理。
条件许可行为
-/
def check_e11cdba5adc5_9 : Rule := ⟨.may, some "未履行业务指导培训、经费保障或者工作监督等职责的", some "网格化服务管理主管部门", "对相关事项作退出处理"⟩
theorem rule_e11cdba5adc5_9 (x : Request) :
    basis check_e11cdba5adc5_9 x = .allowed ↔ established check_e11cdba5adc5_9 x :=
  basis_iff check_e11cdba5adc5_9 x
example : tests check_e11cdba5adc5_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《嘉兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
原文节选
第十七条（节选）　市、县（市、区）精神文明建设工作机构可以会同有关部门采取适当形式对社会反响强烈、群众反映集中的不文明行为予以曝光。
主体许可行为
-/
def check_93a09c89a283_17 : Rule := ⟨.may, none, some "市、县（市、区）精神文明建设工作机构", "会同有关部门采取适当形式对社会反响强烈、群众反映集中的不文明行为予以曝光"⟩
theorem rule_93a09c89a283_17 (x : Request) :
    basis check_93a09c89a283_17 x = .allowed ↔ established check_93a09c89a283_17 x :=
  basis_iff check_93a09c89a283_17 x
example : tests check_93a09c89a283_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
