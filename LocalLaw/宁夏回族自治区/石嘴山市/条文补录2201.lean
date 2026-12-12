import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《石嘴山市城市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
原文节选
第十二条（节选）　交付确认、报送备案具体制度由县（区）城市管理主管部门制定。
制定编制主体
-/
def check_abb49b143a3f_12 : Rule := ⟨"交付确认、报送备案具体制度", "县（区）城市管理主管部门", .prepare, "制定", false, false⟩
theorem rule_abb49b143a3f_12 (e : Evidence) :
    review check_abb49b143a3f_12 e = .missing ↔ gap check_abb49b143a3f_12 e :=
  gap_iff check_abb49b143a3f_12 e
example : tests check_abb49b143a3f_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石嘴山市城市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
原文节选
第二十一条（节选）　无餐厨垃圾收运、处置特许经营许可证，从事餐厨垃圾收运、处置活动的，由城市管理主管部门责令停止违法行为，
责令改正主体
-/
def check_abb49b143a3f_21 : Rule := ⟨"无餐厨垃圾收运、处置特许经营许可证，从事餐厨垃圾收运、处置活动的，", "城市管理主管部门", .orderCorrection, "责令停止违法行为", false, false⟩
theorem rule_abb49b143a3f_21 (e : Evidence) :
    review check_abb49b143a3f_21 e = .missing ↔ gap check_abb49b143a3f_21 e :=
  gap_iff check_abb49b143a3f_21 e
example : tests check_abb49b143a3f_21 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文节选
第十七条（节选）　工业遗产保护标识由市人民政府工业和信息化主管部门发布。
公告发布主体
-/
def check_5d52a1278cf9_17 : Rule := ⟨"工业遗产保护标识", "市人民政府工业和信息化主管部门", .publish, "发布", false, false⟩
theorem rule_5d52a1278cf9_17 (e : Evidence) :
    review check_5d52a1278cf9_17 e = .missing ↔ gap check_5d52a1278cf9_17 e :=
  gap_iff check_5d52a1278cf9_17 e
example : tests check_5d52a1278cf9_17 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第三十五条（节选）　垃圾分类收集站、转运站、公共厕所、洒水车加水点、环卫作业用房等公共环境卫生设施、场所，由市容和环境卫生管理部门负责管理。
办理管理主体
-/
def check_049b5ff1637b_35 : Rule := ⟨"垃圾分类收集站、转运站、公共厕所、洒水车加水点、环卫作业用房等公共环境卫生设施、场所，", "市容和环境卫生管理部门", .administer, "负责管理", false, false⟩
theorem rule_049b5ff1637b_35 (e : Evidence) :
    review check_049b5ff1637b_35 e = .missing ↔ gap check_049b5ff1637b_35 e :=
  gap_iff check_049b5ff1637b_35 e
example : tests check_049b5ff1637b_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第四十七条（节选）　老旧住宅小区的界定，由市、县（区）人民政府确定。
决定审批主体
-/
def check_e18d872fbe8c_47 : Rule := ⟨"老旧住宅小区的界定，", "市、县（区）人民政府", .decide, "确定", false, false⟩
theorem rule_e18d872fbe8c_47 (e : Evidence) :
    review check_e18d872fbe8c_47 e = .missing ↔ gap check_e18d872fbe8c_47 e :=
  gap_iff check_e18d872fbe8c_47 e
example : tests check_e18d872fbe8c_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第八条（节选）　饮用水水源保护区的划定，由市、县人民政府提出划定方案，
制定编制主体
-/
def check_ee218804171f_8 : Rule := ⟨"饮用水水源保护区的划定，", "市、县人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_ee218804171f_8 (e : Evidence) :
    review check_ee218804171f_8 e = .missing ↔ gap check_ee218804171f_8 e :=
  gap_iff check_ee218804171f_8 e
example : tests check_ee218804171f_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
