import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第十三条（节选）　已建成的住宅小区，无养老服务用房或者养老服务用房未达到规划要求和建设标准的，所在地区人民政府应当通过新建、改建、购买、置换、租赁等方式，按照每百户不少于二十平方米的标准进行配置。
条件履责分支核对
-/
def check_fa42ff21b7f9_13 : Rule := ⟨"已建成的住宅小区，无养老服务用房或者养老服务用房未达到规划要求和建设标准的", .caseFact, "所在地区人民政府", .duty, "通过新建、改建、购买、置换、租赁等方式，按照每百户不少于二十平方米的标准进行配置"⟩
theorem rule_fa42ff21b7f9_13 (e : Evidence) :
    favorable (review check_fa42ff21b7f9_13 e) ↔ supported check_fa42ff21b7f9_13 e :=
  review_iff check_fa42ff21b7f9_13 e
example : tests check_fa42ff21b7f9_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第十八条（节选）　立法规划、立法计划正式确定后，法制工作委员会应当会同有关专门委员会、常务委员会工作机构以及市人民政府法制机构，做好统筹协调和实施工作。
事后履责分支核对
-/
def check_f3d48d5c2350_18 : Rule := ⟨"立法规划、立法计划正式确定后", .after, "法制工作委员会", .duty, "会同有关专门委员会、常务委员会工作机构以及市人民政府法制机构，做好统筹协调和实施工作"⟩
theorem rule_f3d48d5c2350_18 (e : Evidence) :
    favorable (review check_f3d48d5c2350_18 e) ↔ supported check_f3d48d5c2350_18 e :=
  review_iff check_f3d48d5c2350_18 e
example : tests check_f3d48d5c2350_18 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第三十九条（节选）　从事车辆清洗、修理以及废品收购、废弃物接纳的，应当保持经营场所和周围环境卫生整洁，采取措施防止污水、废油流溢以及废弃物向外散落，减少恶臭等刺激性气体散发。
条件履责分支核对
-/
def check_0159163edfa0_39 : Rule := ⟨"从事车辆清洗、修理以及废品收购、废弃物接纳的", .caseFact, "", .duty, "保持经营场所和周围环境卫生整洁，采取措施防止污水、废油流溢以及废弃物向外散落，减少恶臭等刺激性气体散发"⟩
theorem rule_0159163edfa0_39 (e : Evidence) :
    favorable (review check_0159163edfa0_39 e) ↔ supported check_0159163edfa0_39 e :=
  review_iff check_0159163edfa0_39 e
example : tests check_0159163edfa0_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第二十七条（节选）　发生重大涉海违法事件或者其他执法困难情形，需要多部门协同执法的，市、县（区）人民政府应当组织相关部门开展联合执法。
条件履责分支核对
-/
def check_6cff3ba4926c_27 : Rule := ⟨"发生重大涉海违法事件或者其他执法困难情形，需要多部门协同执法的", .caseFact, "市、县（区）人民政府", .duty, "组织相关部门开展联合执法"⟩
theorem rule_6cff3ba4926c_27 (e : Evidence) :
    favorable (review check_6cff3ba4926c_27 e) ↔ supported check_6cff3ba4926c_27 e :=
  review_iff check_6cff3ba4926c_27 e
example : tests check_6cff3ba4926c_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第十三条（节选）　商业集中区、历史文化街区等区域，受土地资源等因素限制无法建设二级以上普通消防站的，应当建设小型消防站或者撬装消防站。
条件履责分支核对
-/
def check_e341f0e8bb79_13 : Rule := ⟨"商业集中区、历史文化街区等区域，受土地资源等因素限制无法建设二级以上普通消防站的", .caseFact, "", .duty, "建设小型消防站或者撬装消防站"⟩
theorem rule_e341f0e8bb79_13 (e : Evidence) :
    favorable (review check_e341f0e8bb79_13 e) ↔ supported check_e341f0e8bb79_13 e :=
  review_iff check_e341f0e8bb79_13 e
example : tests check_e341f0e8bb79_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第三十七条（节选）　消防救援人员在执行灭火救援任务时，可以对占用、堵塞消防车通道、消防车登高操作场地等妨碍灭火救援的车辆和其他障碍物，依法实施强制让道或者破损、拆除。
当时授权分支核对
-/
def check_e341f0e8bb79_37 : Rule := ⟨"消防救援人员在执行灭火救援任务时", .atEvent, "", .permission, "对占用、堵塞消防车通道、消防车登高操作场地等妨碍灭火救援的车辆和其他障碍物，依法实施强制让道或者破损、拆除"⟩
theorem rule_e341f0e8bb79_37 (e : Evidence) :
    favorable (review check_e341f0e8bb79_37 e) ↔ supported check_e341f0e8bb79_37 e :=
  review_iff check_e341f0e8bb79_37 e
example : tests check_e341f0e8bb79_37 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
