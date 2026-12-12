import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《通辽市住宅小区公共休闲场地用电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056f7c19a7a52
原文节选
第五条（节选）　发展改革、综合行政执法、市场监督管理、公安、行政审批等有关部门根据各自职责，做好相关工作。
职责分工事项
-/
def check_e446fce4b36b_5 : Rule := ⟨.allocated, "发展改革、综合行政执法、市场监督管理、公安、行政审批等有关部门", "做好相关工作"⟩
theorem rule_e446fce4b36b_5 (x : Record) :
    assess check_e446fce4b36b_5 x = .missing ↔
      x.inScope check_e446fce4b36b_5.office check_e446fce4b36b_5.matter = .yes ∧
      allocation check_e446fce4b36b_5 x = .yes ∧ x.performed check_e446fce4b36b_5.office check_e446fce4b36b_5.matter = .no :=
  missing_iff _ _
example : tests check_e446fce4b36b_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文节选
第五条（节选）　市、旗县级人民政府住房和城乡建设主管部门负责本行政区域内城市供水的监督管理工作。
直接负责事项
-/
def check_4b196dc35cd1_5 : Rule := ⟨.direct, "市、旗县级人民政府住房和城乡建设主管部门", "本行政区域内城市供水的监督管理工作"⟩
theorem rule_4b196dc35cd1_5 (x : Record) :
    assess check_4b196dc35cd1_5 x = .missing ↔
      x.inScope check_4b196dc35cd1_5.office check_4b196dc35cd1_5.matter = .yes ∧
      allocation check_4b196dc35cd1_5 x = .yes ∧ x.performed check_4b196dc35cd1_5.office check_4b196dc35cd1_5.matter = .no :=
  missing_iff _ _
example : tests check_4b196dc35cd1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第四条（节选）　发展改革、住房和城乡建设、自然资源、财政、生态环境、卫生健康、公安、农牧、交通运输、市场监督管理、水务、文化和旅游等部门按照各自职责做好城市市容和环境卫生管理工作。
职责分工事项
-/
def check_a49dbf7bc2f6_4 : Rule := ⟨.allocated, "发展改革、住房和城乡建设、自然资源、财政、生态环境、卫生健康、公安、农牧、交通运输、市场监督管理、水务、文化和旅游等部门", "做好城市市容和环境卫生管理工作"⟩
theorem rule_a49dbf7bc2f6_4 (x : Record) :
    assess check_a49dbf7bc2f6_4 x = .missing ↔
      x.inScope check_a49dbf7bc2f6_4.office check_a49dbf7bc2f6_4.matter = .yes ∧
      allocation check_a49dbf7bc2f6_4 x = .yes ∧ x.performed check_a49dbf7bc2f6_4.office check_a49dbf7bc2f6_4.matter = .no :=
  missing_iff _ _
example : tests check_a49dbf7bc2f6_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第五条（节选）　市、旗县级人民政府排水主管部门负责本行政区域内城市排水监督管理工作。
直接负责事项
-/
def check_b81ffa0b4bf9_5 : Rule := ⟨.direct, "市、旗县级人民政府排水主管部门", "本行政区域内城市排水监督管理工作"⟩
theorem rule_b81ffa0b4bf9_5 (x : Record) :
    assess check_b81ffa0b4bf9_5 x = .missing ↔
      x.inScope check_b81ffa0b4bf9_5.office check_b81ffa0b4bf9_5.matter = .yes ∧
      allocation check_b81ffa0b4bf9_5 x = .yes ∧ x.performed check_b81ffa0b4bf9_5.office check_b81ffa0b4bf9_5.matter = .no :=
  missing_iff _ _
example : tests check_b81ffa0b4bf9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《通辽市城市行道树管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019dadad18bc01f7
原文节选
第五条（节选）　发展改革、财政、自然资源、生态环境、水务、林业和草原、行政审批、城市管理综合行政执法等部门按照各自职责，做好行道树管理工作。
职责分工事项
-/
def check_d6cce980cd24_5 : Rule := ⟨.allocated, "发展改革、财政、自然资源、生态环境、水务、林业和草原、行政审批、城市管理综合行政执法等部门", "做好行道树管理工作"⟩
theorem rule_d6cce980cd24_5 (x : Record) :
    assess check_d6cce980cd24_5 x = .missing ↔
      x.inScope check_d6cce980cd24_5.office check_d6cce980cd24_5.matter = .yes ∧
      allocation check_d6cce980cd24_5 x = .yes ∧ x.performed check_d6cce980cd24_5.office check_d6cce980cd24_5.matter = .no :=
  missing_iff _ _
example : tests check_d6cce980cd24_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《通辽市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3
原文节选
第六条（节选）　市、旗县级人民政府热线主管部门负责本行政区域内热线的监督管理工作。
直接负责事项
-/
def check_fab52d7cb7af_6 : Rule := ⟨.direct, "市、旗县级人民政府热线主管部门", "本行政区域内热线的监督管理工作"⟩
theorem rule_fab52d7cb7af_6 (x : Record) :
    assess check_fab52d7cb7af_6 x = .missing ↔
      x.inScope check_fab52d7cb7af_6.office check_fab52d7cb7af_6.matter = .yes ∧
      allocation check_fab52d7cb7af_6 x = .yes ∧ x.performed check_fab52d7cb7af_6.office check_fab52d7cb7af_6.matter = .no :=
  missing_iff _ _
example : tests check_fab52d7cb7af_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《通辽市沙化土地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d
原文节选
第五条（节选）　市、旗县级人民政府林业草原主管部门负责组织、协调、指导本行政区域内沙化土地的治理工作。
直接负责事项
-/
def check_9fc27101db85_5 : Rule := ⟨.direct, "市、旗县级人民政府林业草原主管部门", "组织、协调、指导本行政区域内沙化土地的治理工作"⟩
theorem rule_9fc27101db85_5 (x : Record) :
    assess check_9fc27101db85_5 x = .missing ↔
      x.inScope check_9fc27101db85_5.office check_9fc27101db85_5.matter = .yes ∧
      allocation check_9fc27101db85_5 x = .yes ∧ x.performed check_9fc27101db85_5.office check_9fc27101db85_5.matter = .no :=
  missing_iff _ _
example : tests check_9fc27101db85_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文节选
第五条（节选）　市、旗县级精神文明建设委员会负责统筹推进本行政区域内移风易俗工作。
直接负责事项
-/
def check_bb92fda25d60_5 : Rule := ⟨.direct, "市、旗县级精神文明建设委员会", "统筹推进本行政区域内移风易俗工作"⟩
theorem rule_bb92fda25d60_5 (x : Record) :
    assess check_bb92fda25d60_5 x = .missing ↔
      x.inScope check_bb92fda25d60_5.office check_bb92fda25d60_5.matter = .yes ∧
      allocation check_bb92fda25d60_5 x = .yes ∧ x.performed check_bb92fda25d60_5.office check_bb92fda25d60_5.matter = .no :=
  missing_iff _ _
example : tests check_bb92fda25d60_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《通辽市肉牛种源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b
原文节选
第五条（节选）　行政审批部门负责相对集中行政许可地区肉牛种源相关市场主体登记。
直接负责事项
-/
def check_0c2dd2b2e6f6_5 : Rule := ⟨.direct, "行政审批部门", "相对集中行政许可地区肉牛种源相关市场主体登记"⟩
theorem rule_0c2dd2b2e6f6_5 (x : Record) :
    assess check_0c2dd2b2e6f6_5 x = .missing ↔
      x.inScope check_0c2dd2b2e6f6_5.office check_0c2dd2b2e6f6_5.matter = .yes ∧
      allocation check_0c2dd2b2e6f6_5 x = .yes ∧ x.performed check_0c2dd2b2e6f6_5.office check_0c2dd2b2e6f6_5.matter = .no :=
  missing_iff _ _
example : tests check_0c2dd2b2e6f6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《通辽市蒙医正骨保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966190811c4975
原文节选
第八条（节选）　市、旗县级人民政府发展改革、财政、市场监督管理等有关部门在各自职责范围内做好蒙医正骨保护工作。
职责分工事项
-/
def check_79a6c54cd685_8 : Rule := ⟨.allocated, "市、旗县级人民政府发展改革、财政、市场监督管理等有关部门", "做好蒙医正骨保护工作"⟩
theorem rule_79a6c54cd685_8 (x : Record) :
    assess check_79a6c54cd685_8 x = .missing ↔
      x.inScope check_79a6c54cd685_8.office check_79a6c54cd685_8.matter = .yes ∧
      allocation check_79a6c54cd685_8 x = .yes ∧ x.performed check_79a6c54cd685_8.office check_79a6c54cd685_8.matter = .no :=
  missing_iff _ _
example : tests check_79a6c54cd685_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《通辽市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05701f21d381b
原文节选
第十条（节选）　市、旗县级人民政府自然资源、住房城乡建设、农牧、应急管理、卫生健康、交通运输、公安、林业草原等其他有关部门按照各自职责做好饮用水水源监督管理工作。
职责分工事项
-/
def check_93acefba464f_10 : Rule := ⟨.allocated, "市、旗县级人民政府自然资源、住房城乡建设、农牧、应急管理、卫生健康、交通运输、公安、林业草原等其他有关部门", "做好饮用水水源监督管理工作"⟩
theorem rule_93acefba464f_10 (x : Record) :
    assess check_93acefba464f_10 x = .missing ↔
      x.inScope check_93acefba464f_10.office check_93acefba464f_10.matter = .yes ∧
      allocation check_93acefba464f_10 x = .yes ∧ x.performed check_93acefba464f_10.office check_93acefba464f_10.matter = .no :=
  missing_iff _ _
example : tests check_93acefba464f_10 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
