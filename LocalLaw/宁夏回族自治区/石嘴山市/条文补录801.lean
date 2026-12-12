import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《石嘴山市城市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
原文节选
第十四条（节选）　市城市管理主管部门负责指导本市餐厨垃圾的监督管理工作。
直接负责事项
-/
def check_abb49b143a3f_14 : Rule := ⟨.direct, "市城市管理主管部门", "指导本市餐厨垃圾的监督管理工作"⟩
theorem rule_abb49b143a3f_14 (x : Record) :
    assess check_abb49b143a3f_14 x = .missing ↔
      x.inScope check_abb49b143a3f_14.office check_abb49b143a3f_14.matter = .yes ∧
      allocation check_abb49b143a3f_14 x = .yes ∧ x.performed check_abb49b143a3f_14.office check_abb49b143a3f_14.matter = .no :=
  missing_iff _ _
example : tests check_abb49b143a3f_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文节选
第七条（节选）　市、县（区）人民政府负责辖区工业企业大气污染防治工作。
直接负责事项
-/
def check_cf4631e12b72_7 : Rule := ⟨.direct, "市、县（区）人民政府", "辖区工业企业大气污染防治工作"⟩
theorem rule_cf4631e12b72_7 (x : Record) :
    assess check_cf4631e12b72_7 x = .missing ↔
      x.inScope check_cf4631e12b72_7.office check_cf4631e12b72_7.matter = .yes ∧
      allocation check_cf4631e12b72_7 x = .yes ∧ x.performed check_cf4631e12b72_7.office check_cf4631e12b72_7.matter = .no :=
  missing_iff _ _
example : tests check_cf4631e12b72_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文节选
第五条（节选）　市人民政府工业和信息化主管部门负责工业遗产调查、认定、保护、利用及其监督管理工作。
直接负责事项
-/
def check_5d52a1278cf9_5 : Rule := ⟨.direct, "市人民政府工业和信息化主管部门", "工业遗产调查、认定、保护、利用及其监督管理工作"⟩
theorem rule_5d52a1278cf9_5 (x : Record) :
    assess check_5d52a1278cf9_5 x = .missing ↔
      x.inScope check_5d52a1278cf9_5.office check_5d52a1278cf9_5.matter = .yes ∧
      allocation check_5d52a1278cf9_5 x = .yes ∧ x.performed check_5d52a1278cf9_5.office check_5d52a1278cf9_5.matter = .no :=
  missing_iff _ _
example : tests check_5d52a1278cf9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石嘴山市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940725430e25f3
原文节选
第四条（节选）　市、县（区）人民政府自然资源主管部门负责湿地保护、利用、修复的监督管理工作。
直接负责事项
-/
def check_01a1ca8ec1fb_4 : Rule := ⟨.direct, "市、县（区）人民政府自然资源主管部门", "湿地保护、利用、修复的监督管理工作"⟩
theorem rule_01a1ca8ec1fb_4 (x : Record) :
    assess check_01a1ca8ec1fb_4 x = .missing ↔
      x.inScope check_01a1ca8ec1fb_4.office check_01a1ca8ec1fb_4.matter = .yes ∧
      allocation check_01a1ca8ec1fb_4 x = .yes ∧ x.performed check_01a1ca8ec1fb_4.office check_01a1ca8ec1fb_4.matter = .no :=
  missing_iff _ _
example : tests check_01a1ca8ec1fb_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第五条（节选）　市住房和城乡建设部门负责全市物业管理活动的监督管理工作。
直接负责事项
-/
def check_e18d872fbe8c_5 : Rule := ⟨.direct, "市住房和城乡建设部门", "全市物业管理活动的监督管理工作"⟩
theorem rule_e18d872fbe8c_5 (x : Record) :
    assess check_e18d872fbe8c_5 x = .missing ↔
      x.inScope check_e18d872fbe8c_5.office check_e18d872fbe8c_5.matter = .yes ∧
      allocation check_e18d872fbe8c_5 x = .yes ∧ x.performed check_e18d872fbe8c_5.office check_e18d872fbe8c_5.matter = .no :=
  missing_iff _ _
example : tests check_e18d872fbe8c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
