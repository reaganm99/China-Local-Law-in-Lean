import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第六条（节选）　县（市、区）城管执法部门负责本行政区域市容和环境卫生监督管理工作。
直接负责事项
-/
def check_9747cfaed074_6 : Rule := ⟨.direct, "县（市、区）城管执法部门", "本行政区域市容和环境卫生监督管理工作"⟩
theorem rule_9747cfaed074_6 (x : Record) :
    assess check_9747cfaed074_6 x = .missing ↔
      x.inScope check_9747cfaed074_6.office check_9747cfaed074_6.matter = .yes ∧
      allocation check_9747cfaed074_6 x = .yes ∧ x.performed check_9747cfaed074_6.office check_9747cfaed074_6.matter = .no :=
  missing_iff _ _
example : tests check_9747cfaed074_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第五条（节选）　市排水主管部门负责全市排水与污水处理工作的指导、监督和管理。
直接负责事项
-/
def check_7cad9ed62e72_5 : Rule := ⟨.direct, "市排水主管部门", "全市排水与污水处理工作的指导、监督和管理"⟩
theorem rule_7cad9ed62e72_5 (x : Record) :
    assess check_7cad9ed62e72_5 x = .missing ↔
      x.inScope check_7cad9ed62e72_5.office check_7cad9ed62e72_5.matter = .yes ∧
      allocation check_7cad9ed62e72_5 x = .yes ∧ x.performed check_7cad9ed62e72_5.office check_7cad9ed62e72_5.matter = .no :=
  missing_iff _ _
example : tests check_7cad9ed62e72_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第五条（节选）　县（市、区）城市绿化行政主管部门负责各自行政区域内的城市绿化管理工作。
直接负责事项
-/
def check_a46551985046_5 : Rule := ⟨.direct, "县（市、区）城市绿化行政主管部门", "各自行政区域内的城市绿化管理工作"⟩
theorem rule_a46551985046_5 (x : Record) :
    assess check_a46551985046_5 x = .missing ↔
      x.inScope check_a46551985046_5.office check_a46551985046_5.matter = .yes ∧
      allocation check_a46551985046_5 x = .yes ∧ x.performed check_a46551985046_5.office check_a46551985046_5.matter = .no :=
  missing_iff _ _
example : tests check_a46551985046_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阜阳市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda
原文节选
第四条（节选）　消防救援机构负责实施消防安全综合监督管理、综合性消防救援、消防监督执法和火灾事故调查处理等工作。
直接负责事项
-/
def check_d5d737dec897_4 : Rule := ⟨.direct, "消防救援机构", "实施消防安全综合监督管理、综合性消防救援、消防监督执法和火灾事故调查处理等工作"⟩
theorem rule_d5d737dec897_4 (x : Record) :
    assess check_d5d737dec897_4 x = .missing ↔
      x.inScope check_d5d737dec897_4.office check_d5d737dec897_4.matter = .yes ∧
      allocation check_d5d737dec897_4 x = .yes ∧ x.performed check_d5d737dec897_4.office check_d5d737dec897_4.matter = .no :=
  missing_iff _ _
example : tests check_d5d737dec897_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阜阳市燃放烟花爆竹和大盘香管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e3120df34557
原文节选
第八条（节选）　工商（市场监管）部门负责依法查处非法经营大盘香的行为。
直接负责事项
-/
def check_deec2c884fd2_8 : Rule := ⟨.direct, "工商（市场监管）部门", "依法查处非法经营大盘香的行为"⟩
theorem rule_deec2c884fd2_8 (x : Record) :
    assess check_deec2c884fd2_8 x = .missing ↔
      x.inScope check_deec2c884fd2_8.office check_deec2c884fd2_8.matter = .yes ∧
      allocation check_deec2c884fd2_8 x = .yes ∧ x.performed check_deec2c884fd2_8.office check_deec2c884fd2_8.matter = .no :=
  missing_iff _ _
example : tests check_deec2c884fd2_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阜阳市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d67ee7501b3
原文节选
第四条（节选）　城乡建设部门负责电梯底坑、井道、机房等工程质量的监督管理工作。
直接负责事项
-/
def check_c3bd49e4f748_4 : Rule := ⟨.direct, "城乡建设部门", "电梯底坑、井道、机房等工程质量的监督管理工作"⟩
theorem rule_c3bd49e4f748_4 (x : Record) :
    assess check_c3bd49e4f748_4 x = .missing ↔
      x.inScope check_c3bd49e4f748_4.office check_c3bd49e4f748_4.matter = .yes ∧
      allocation check_c3bd49e4f748_4 x = .yes ∧ x.performed check_c3bd49e4f748_4.office check_c3bd49e4f748_4.matter = .no :=
  missing_iff _ _
example : tests check_c3bd49e4f748_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阜阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba07154594c36
原文节选
第五条（节选）　文化和旅游主管部门负责非物质文化遗产保护工作。
直接负责事项
-/
def check_32ac79206290_5 : Rule := ⟨.direct, "文化和旅游主管部门", "非物质文化遗产保护工作"⟩
theorem rule_32ac79206290_5 (x : Record) :
    assess check_32ac79206290_5 x = .missing ↔
      x.inScope check_32ac79206290_5.office check_32ac79206290_5.matter = .yes ∧
      allocation check_32ac79206290_5 x = .yes ∧ x.performed check_32ac79206290_5.office check_32ac79206290_5.matter = .no :=
  missing_iff _ _
example : tests check_32ac79206290_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阜阳市餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f6f03911ebe
原文节选
第六条（节选）　市、县（市、区）人民政府市场监管部门负责对餐饮服务从业人员佩戴口罩情况进行监督管理。
直接负责事项
-/
def check_b8af5bcee49b_6 : Rule := ⟨.direct, "市、县（市、区）人民政府市场监管部门", "对餐饮服务从业人员佩戴口罩情况进行监督管理"⟩
theorem rule_b8af5bcee49b_6 (x : Record) :
    assess check_b8af5bcee49b_6 x = .missing ↔
      x.inScope check_b8af5bcee49b_6.office check_b8af5bcee49b_6.matter = .yes ∧
      allocation check_b8af5bcee49b_6 x = .yes ∧ x.performed check_b8af5bcee49b_6.office check_b8af5bcee49b_6.matter = .no :=
  missing_iff _ _
example : tests check_b8af5bcee49b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第六条（节选）　市、县（市、区）人民政府水行政、农业农村、发展改革、自然资源和规划、公安、卫生健康、城乡建设、城管执法、交通运输、林业等有关部门应当按照各自职责，做好饮用水水源保护的有关工作。
职责分工事项
-/
def check_52420e97313a_6 : Rule := ⟨.allocated, "市、县（市、区）人民政府水行政、农业农村、发展改革、自然资源和规划、公安、卫生健康、城乡建设、城管执法、交通运输、林业等有关部门", "做好饮用水水源保护的有关工作"⟩
theorem rule_52420e97313a_6 (x : Record) :
    assess check_52420e97313a_6 x = .missing ↔
      x.inScope check_52420e97313a_6.office check_52420e97313a_6.matter = .yes ∧
      allocation check_52420e97313a_6 x = .yes ∧ x.performed check_52420e97313a_6.office check_52420e97313a_6.matter = .no :=
  missing_iff _ _
example : tests check_52420e97313a_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
