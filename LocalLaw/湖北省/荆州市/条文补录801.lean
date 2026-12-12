import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第六条（节选）　自然资源和规划、住房和城乡建设、发展和改革、市场监督管理、财政、人民防空、应急管理等部门按照各自职责，共同做好停车管理相关工作。
职责分工事项
-/
def check_e7e4a3396f0b_6 : Rule := ⟨.allocated, "自然资源和规划、住房和城乡建设、发展和改革、市场监督管理、财政、人民防空、应急管理等部门", "共同做好停车管理相关工作"⟩
theorem rule_e7e4a3396f0b_6 (x : Record) :
    assess check_e7e4a3396f0b_6 x = .missing ↔
      x.inScope check_e7e4a3396f0b_6.office check_e7e4a3396f0b_6.matter = .yes ∧
      allocation check_e7e4a3396f0b_6 x = .yes ∧ x.performed check_e7e4a3396f0b_6.office check_e7e4a3396f0b_6.matter = .no :=
  missing_iff _ _
example : tests check_e7e4a3396f0b_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《荆州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
原文节选
第七条（节选）　住房和城乡建设部门负责房屋建筑、市政基础设施、建（构）筑物拆除等工程施工扬尘污染防治监督管理工作。
直接负责事项
-/
def check_7c25b2964ba1_7 : Rule := ⟨.direct, "住房和城乡建设部门", "房屋建筑、市政基础设施、建（构）筑物拆除等工程施工扬尘污染防治监督管理工作"⟩
theorem rule_7c25b2964ba1_7 (x : Record) :
    assess check_7c25b2964ba1_7 x = .missing ↔
      x.inScope check_7c25b2964ba1_7.office check_7c25b2964ba1_7.matter = .yes ∧
      allocation check_7c25b2964ba1_7 x = .yes ∧ x.performed check_7c25b2964ba1_7.office check_7c25b2964ba1_7.matter = .no :=
  missing_iff _ _
example : tests check_7c25b2964ba1_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第五条（节选）　水行政主管部门负责流域水安全、水资源、生态流量、水土保持、水域岸线等的管理、保护与综合利用工作。
直接负责事项
-/
def check_eec162da5149_5 : Rule := ⟨.direct, "水行政主管部门", "流域水安全、水资源、生态流量、水土保持、水域岸线等的管理、保护与综合利用工作"⟩
theorem rule_eec162da5149_5 (x : Record) :
    assess check_eec162da5149_5 x = .missing ↔
      x.inScope check_eec162da5149_5.office check_eec162da5149_5.matter = .yes ∧
      allocation check_eec162da5149_5 x = .yes ∧ x.performed check_eec162da5149_5.office check_eec162da5149_5.matter = .no :=
  missing_iff _ _
example : tests check_eec162da5149_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文节选
第五条（节选）　退役军人事务部门负责本行政区域内烈士纪念设施类革命遗存的保护工作。
直接负责事项
-/
def check_cf7f1cc76ff7_5 : Rule := ⟨.direct, "退役军人事务部门", "本行政区域内烈士纪念设施类革命遗存的保护工作"⟩
theorem rule_cf7f1cc76ff7_5 (x : Record) :
    assess check_cf7f1cc76ff7_5 x = .missing ↔
      x.inScope check_cf7f1cc76ff7_5.office check_cf7f1cc76ff7_5.matter = .yes ∧
      allocation check_cf7f1cc76ff7_5 x = .yes ∧ x.performed check_cf7f1cc76ff7_5.office check_cf7f1cc76ff7_5.matter = .no :=
  missing_iff _ _
example : tests check_cf7f1cc76ff7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文节选
第六条（节选）　公安机关交通管理部门负责电动自行车登记和交通安全管理工作。
直接负责事项
-/
def check_158a42322335_6 : Rule := ⟨.direct, "公安机关交通管理部门", "电动自行车登记和交通安全管理工作"⟩
theorem rule_158a42322335_6 (x : Record) :
    assess check_158a42322335_6 x = .missing ↔
      x.inScope check_158a42322335_6.office check_158a42322335_6.matter = .yes ∧
      allocation check_158a42322335_6 x = .yes ∧ x.performed check_158a42322335_6.office check_158a42322335_6.matter = .no :=
  missing_iff _ _
example : tests check_158a42322335_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《荆州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346
原文节选
第四条（节选）　生态环境主管部门负责餐饮服务业油烟污染防治的统一监督管理。
直接负责事项
-/
def check_de020c3de45f_4 : Rule := ⟨.direct, "生态环境主管部门", "餐饮服务业油烟污染防治的统一监督管理"⟩
theorem rule_de020c3de45f_4 (x : Record) :
    assess check_de020c3de45f_4 x = .missing ↔
      x.inScope check_de020c3de45f_4.office check_de020c3de45f_4.matter = .yes ∧
      allocation check_de020c3de45f_4 x = .yes ∧ x.performed check_de020c3de45f_4.office check_de020c3de45f_4.matter = .no :=
  missing_iff _ _
example : tests check_de020c3de45f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
