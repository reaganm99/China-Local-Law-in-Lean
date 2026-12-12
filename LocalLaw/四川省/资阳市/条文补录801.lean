import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文节选
第六条（节选）　生态环境主管部门负责对山体保护范围内违法倾倒、堆放、填埋工业固体废物和危险废物、焚烧秸秆等行为进行监督管理。
直接负责事项
-/
def check_a770aac2e55d_6 : Rule := ⟨.direct, "生态环境主管部门", "对山体保护范围内违法倾倒、堆放、填埋工业固体废物和危险废物、焚烧秸秆等行为进行监督管理"⟩
theorem rule_a770aac2e55d_6 (x : Record) :
    assess check_a770aac2e55d_6 x = .missing ↔
      x.inScope check_a770aac2e55d_6.office check_a770aac2e55d_6.matter = .yes ∧
      allocation check_a770aac2e55d_6 x = .yes ∧ x.performed check_a770aac2e55d_6.office check_a770aac2e55d_6.matter = .no :=
  missing_iff _ _
example : tests check_a770aac2e55d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第五条（节选）　城市管理行政执法部门负责中心城区市容和环境卫生监督管理工作。
直接负责事项
-/
def check_c5a06f06bd49_5 : Rule := ⟨.direct, "城市管理行政执法部门", "中心城区市容和环境卫生监督管理工作"⟩
theorem rule_c5a06f06bd49_5 (x : Record) :
    assess check_c5a06f06bd49_5 x = .missing ↔
      x.inScope check_c5a06f06bd49_5.office check_c5a06f06bd49_5.matter = .yes ∧
      allocation check_c5a06f06bd49_5 x = .yes ∧ x.performed check_c5a06f06bd49_5.office check_c5a06f06bd49_5.matter = .no :=
  missing_iff _ _
example : tests check_c5a06f06bd49_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第十五条（节选）　市人民代表大会常务委员会法制工作机构负责立法项目库的日常管理工作。
直接负责事项
-/
def check_463c8cd5aa99_15 : Rule := ⟨.direct, "市人民代表大会常务委员会法制工作机构", "立法项目库的日常管理工作"⟩
theorem rule_463c8cd5aa99_15 (x : Record) :
    assess check_463c8cd5aa99_15 x = .missing ↔
      x.inScope check_463c8cd5aa99_15.office check_463c8cd5aa99_15.matter = .yes ∧
      allocation check_463c8cd5aa99_15 x = .yes ∧ x.performed check_463c8cd5aa99_15.office check_463c8cd5aa99_15.matter = .no :=
  missing_iff _ _
example : tests check_463c8cd5aa99_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第四十七条（节选）　市、县（区）人民政府、人民法院和人民检察院应当按照各自职责，推动完善知识产权保护体系；
职责分工事项
-/
def check_e2b28ad575cd_47 : Rule := ⟨.allocated, "市、县（区）人民政府、人民法院和人民检察院", "推动完善知识产权保护体系"⟩
theorem rule_e2b28ad575cd_47 (x : Record) :
    assess check_e2b28ad575cd_47 x = .missing ↔
      x.inScope check_e2b28ad575cd_47.office check_e2b28ad575cd_47.matter = .yes ∧
      allocation check_e2b28ad575cd_47 x = .yes ∧ x.performed check_e2b28ad575cd_47.office check_e2b28ad575cd_47.matter = .no :=
  missing_iff _ _
example : tests check_e2b28ad575cd_47 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文节选
第六条（节选）　生态环境、城市管理行政执法、卫生健康、农业农村、公安机关、自然资源和规划、住房和城乡建设、应急管理、消防救援等有关部门在各自职责范围内对农贸市场实施监督管理。
职责分工事项
-/
def check_7783ed141a44_6 : Rule := ⟨.allocated, "生态环境、城市管理行政执法、卫生健康、农业农村、公安机关、自然资源和规划、住房和城乡建设、应急管理、消防救援等有关部门", "对农贸市场实施监督管理"⟩
theorem rule_7783ed141a44_6 (x : Record) :
    assess check_7783ed141a44_6 x = .missing ↔
      x.inScope check_7783ed141a44_6.office check_7783ed141a44_6.matter = .yes ∧
      allocation check_7783ed141a44_6 x = .yes ∧ x.performed check_7783ed141a44_6.office check_7783ed141a44_6.matter = .no :=
  missing_iff _ _
example : tests check_7783ed141a44_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文节选
第五条（节选）　自然资源和规划、住房和城乡建设、交通运输、公安、市场监督管理、水行政、发展改革、财政、生态环境、应急管理等部门按照各自职责做好建筑垃圾管理相关工作。
职责分工事项
-/
def check_5652cb56fbaf_5 : Rule := ⟨.allocated, "自然资源和规划、住房和城乡建设、交通运输、公安、市场监督管理、水行政、发展改革、财政、生态环境、应急管理等部门", "做好建筑垃圾管理相关工作"⟩
theorem rule_5652cb56fbaf_5 (x : Record) :
    assess check_5652cb56fbaf_5 x = .missing ↔
      x.inScope check_5652cb56fbaf_5.office check_5652cb56fbaf_5.matter = .yes ∧
      allocation check_5652cb56fbaf_5 x = .yes ∧ x.performed check_5652cb56fbaf_5.office check_5652cb56fbaf_5.matter = .no :=
  missing_iff _ _
example : tests check_5652cb56fbaf_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文节选
第四条（节选）　自然资源和规划、住房和城乡建设部门负责机动车停车设施规划、建设的管理工作。
直接负责事项
-/
def check_be2d2b58c510_4 : Rule := ⟨.direct, "自然资源和规划、住房和城乡建设部门", "机动车停车设施规划、建设的管理工作"⟩
theorem rule_be2d2b58c510_4 (x : Record) :
    assess check_be2d2b58c510_4 x = .missing ↔
      x.inScope check_be2d2b58c510_4.office check_be2d2b58c510_4.matter = .yes ∧
      allocation check_be2d2b58c510_4 x = .yes ∧ x.performed check_be2d2b58c510_4.office check_be2d2b58c510_4.matter = .no :=
  missing_iff _ _
example : tests check_be2d2b58c510_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第十五条（节选）　城管行政执法部门负责城市建成区内生活垃圾恶臭排放的统一监督管理。
直接负责事项
-/
def check_575e05332953_15 : Rule := ⟨.direct, "城管行政执法部门", "城市建成区内生活垃圾恶臭排放的统一监督管理"⟩
theorem rule_575e05332953_15 (x : Record) :
    assess check_575e05332953_15 x = .missing ↔
      x.inScope check_575e05332953_15.office check_575e05332953_15.matter = .yes ∧
      allocation check_575e05332953_15 x = .yes ∧ x.performed check_575e05332953_15.office check_575e05332953_15.matter = .no :=
  missing_iff _ _
example : tests check_575e05332953_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文节选
第五条（节选）　市、县人民政府文物主管部门负责对安岳石刻的保护管理和合理利用实施监督管理。
直接负责事项
-/
def check_6ddd552e21a3_5 : Rule := ⟨.direct, "市、县人民政府文物主管部门", "对安岳石刻的保护管理和合理利用实施监督管理"⟩
theorem rule_6ddd552e21a3_5 (x : Record) :
    assess check_6ddd552e21a3_5 x = .missing ↔
      x.inScope check_6ddd552e21a3_5.office check_6ddd552e21a3_5.matter = .yes ∧
      allocation check_6ddd552e21a3_5 x = .yes ∧ x.performed check_6ddd552e21a3_5.office check_6ddd552e21a3_5.matter = .no :=
  missing_iff _ _
example : tests check_6ddd552e21a3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第四条（节选）　市、县（区）精神文明建设委员会办事机构负责本行政区域内文明行为促进工作的指导、协调、监督。
直接负责事项
-/
def check_8467c397cbfe_4 : Rule := ⟨.direct, "市、县（区）精神文明建设委员会办事机构", "本行政区域内文明行为促进工作的指导、协调、监督"⟩
theorem rule_8467c397cbfe_4 (x : Record) :
    assess check_8467c397cbfe_4 x = .missing ↔
      x.inScope check_8467c397cbfe_4.office check_8467c397cbfe_4.matter = .yes ∧
      allocation check_8467c397cbfe_4 x = .yes ∧ x.performed check_8467c397cbfe_4.office check_8467c397cbfe_4.matter = .no :=
  missing_iff _ _
example : tests check_8467c397cbfe_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第五条（节选）　市、县（区）人民政府住房和城乡建设主管部门负责物业管理活动的指导和监督管理。
直接负责事项
-/
def check_8a1feecfd901_5 : Rule := ⟨.direct, "市、县（区）人民政府住房和城乡建设主管部门", "物业管理活动的指导和监督管理"⟩
theorem rule_8a1feecfd901_5 (x : Record) :
    assess check_8a1feecfd901_5 x = .missing ↔
      x.inScope check_8a1feecfd901_5.office check_8a1feecfd901_5.matter = .yes ∧
      allocation check_8a1feecfd901_5 x = .yes ∧ x.performed check_8a1feecfd901_5.office check_8a1feecfd901_5.matter = .no :=
  missing_iff _ _
example : tests check_8a1feecfd901_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第四十二条（节选）　生态环境主管部门负责物业服务区域及其周边环境污染源的监督管理。
直接负责事项
-/
def check_8a1feecfd901_42 : Rule := ⟨.direct, "生态环境主管部门", "物业服务区域及其周边环境污染源的监督管理"⟩
theorem rule_8a1feecfd901_42 (x : Record) :
    assess check_8a1feecfd901_42 x = .missing ↔
      x.inScope check_8a1feecfd901_42.office check_8a1feecfd901_42.matter = .yes ∧
      allocation check_8a1feecfd901_42 x = .yes ∧ x.performed check_8a1feecfd901_42.office check_8a1feecfd901_42.matter = .no :=
  missing_iff _ _
example : tests check_8a1feecfd901_42 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
