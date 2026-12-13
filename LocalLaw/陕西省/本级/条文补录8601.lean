import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《陕西省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c569ba0640
原文节选
第十三条（节选）　除办理举报工作需要外，任何单位和个人不得追查举报人的姓名、单位、住址。
禁止事项明示除外核对
-/
def check_b7a54b5d0b4a_13 : Rule :=
  ⟨"任何单位和个人", .ban, "追查举报人的姓名、单位、住址", "办理举报工作需要"⟩
theorem rule_b7a54b5d0b4a_13 (e : Evidence) :
    (review check_b7a54b5d0b4a_13 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_b7a54b5d0b4a_13.exception = .yes) ∧
    (review check_b7a54b5d0b4a_13 e = ordinary check_b7a54b5d0b4a_13.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_b7a54b5d0b4a_13.exception = .no ∧ e.happened check_b7a54b5d0b4a_13.action = .yes) :=
  ⟨exception_iff check_b7a54b5d0b4a_13 e, main_iff check_b7a54b5d0b4a_13 e⟩
example : tests check_b7a54b5d0b4a_13 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第三十三条（节选）　在历史文化街区、历史文化名镇、名村、传统村落核心保护范围内，不得进行新建、扩建活动。但新建、扩建必要的基础设施、公共服务设施和人居环境改善项目除外。
禁止事项明示除外核对
-/
def check_d3e0ed22b841_33 : Rule :=
  ⟨"在历史文化街区、历史文化名镇、名村、传统村落核心保护范围内，", .ban, "进行新建、扩建活动", "新建、扩建必要的基础设施、公共服务设施和人居环境改善项目"⟩
theorem rule_d3e0ed22b841_33 (e : Evidence) :
    (review check_d3e0ed22b841_33 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_d3e0ed22b841_33.exception = .yes) ∧
    (review check_d3e0ed22b841_33 e = ordinary check_d3e0ed22b841_33.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_d3e0ed22b841_33.exception = .no ∧ e.happened check_d3e0ed22b841_33.action = .yes) :=
  ⟨exception_iff check_d3e0ed22b841_33 e, main_iff check_d3e0ed22b841_33 e⟩
example : tests check_d3e0ed22b841_33 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第二十一条（节选）　土地使用权抵押金额不得超过评估地价的百分之六十五。依照本办法第十二条、第十三条规定程序取得的土地使用权除外。
禁止事项明示除外核对
-/
def check_550fe6edd2e0_21 : Rule :=
  ⟨"土地使用权抵押金额", .ban, "超过评估地价的百分之六十五", "依照本办法第十二条、第十三条规定程序取得的土地使用权"⟩
theorem rule_550fe6edd2e0_21 (e : Evidence) :
    (review check_550fe6edd2e0_21 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_550fe6edd2e0_21.exception = .yes) ∧
    (review check_550fe6edd2e0_21 e = ordinary check_550fe6edd2e0_21.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_550fe6edd2e0_21.exception = .no ∧ e.happened check_550fe6edd2e0_21.action = .yes) :=
  ⟨exception_iff check_550fe6edd2e0_21 e, main_iff check_550fe6edd2e0_21 e⟩
example : tests check_550fe6edd2e0_21 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第十六条（节选）　赡养人之间签订赡养协议应当征得老年人同意，但是老年人是无民事行为能力人的除外。
义务事项明示除外核对
-/
def check_d8db80da7842_16 : Rule :=
  ⟨"赡养人之间签订赡养协议", .duty, "征得老年人同意", "老年人是无民事行为能力人的"⟩
theorem rule_d8db80da7842_16 (e : Evidence) :
    (review check_d8db80da7842_16 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_d8db80da7842_16.exception = .yes) ∧
    (review check_d8db80da7842_16 e = ordinary check_d8db80da7842_16.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_d8db80da7842_16.exception = .no ∧ e.happened check_d8db80da7842_16.action = .yes) :=
  ⟨exception_iff check_d8db80da7842_16 e, main_iff check_d8db80da7842_16 e⟩
example : tests check_d8db80da7842_16 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文节选
第十九条（节选）　城市规划区和县人民政府所在地的镇内新建、改建、扩建的建设工程及其附属建筑、临时设施，禁止使用黏土实心砖，但列入文物保护的古建筑修缮工程除外。
禁止事项明示除外核对
-/
def check_0dc05f45e9b9_19 : Rule :=
  ⟨"城市规划区和县人民政府所在地的镇内新建、改建、扩建的建设工程及其附属建筑、临时设施，", .ban, "使用黏土实心砖", "列入文物保护的古建筑修缮工程"⟩
theorem rule_0dc05f45e9b9_19 (e : Evidence) :
    (review check_0dc05f45e9b9_19 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_0dc05f45e9b9_19.exception = .yes) ∧
    (review check_0dc05f45e9b9_19 e = ordinary check_0dc05f45e9b9_19.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_0dc05f45e9b9_19.exception = .no ∧ e.happened check_0dc05f45e9b9_19.action = .yes) :=
  ⟨exception_iff check_0dc05f45e9b9_19 e, main_iff check_0dc05f45e9b9_19 e⟩
example : tests check_0dc05f45e9b9_19 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第十四条（节选）　设置或者使用无线电台（站）应当向省无线电主管部门或者其派出机构申请取得无线电台执照，但设置或者使用地面公众移动通信终端、单收无线电台（站）、国家无线电管理机构规定的微功率短距离无线电台（站）以及其他按照规定不需要取得无线电台执照的情形除外。
义务事项明示除外核对
-/
def check_7b73e7fdc556_14 : Rule :=
  ⟨"设置或者使用无线电台（站）", .duty, "向省无线电主管部门或者其派出机构申请取得无线电台执照", "设置或者使用地面公众移动通信终端、单收无线电台（站）、国家无线电管理机构规定的微功率短距离无线电台（站）以及其他按照规定不需要取得无线电台执照的情形"⟩
theorem rule_7b73e7fdc556_14 (e : Evidence) :
    (review check_7b73e7fdc556_14 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_7b73e7fdc556_14.exception = .yes) ∧
    (review check_7b73e7fdc556_14 e = ordinary check_7b73e7fdc556_14.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_7b73e7fdc556_14.exception = .no ∧ e.happened check_7b73e7fdc556_14.action = .yes) :=
  ⟨exception_iff check_7b73e7fdc556_14 e, main_iff check_7b73e7fdc556_14 e⟩
example : tests check_7b73e7fdc556_14 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第九条（节选）　禁止在汉江、丹江岸线一公里范围内新建、改建、扩建尾矿库，但是以提升安全、生态环境保护水平为目的的改建除外。
禁止事项明示除外核对
-/
def check_57107dad1d56_9 : Rule :=
  ⟨"", .ban, "在汉江、丹江岸线一公里范围内新建、改建、扩建尾矿库", "以提升安全、生态环境保护水平为目的的改建"⟩
theorem rule_57107dad1d56_9 (e : Evidence) :
    (review check_57107dad1d56_9 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_57107dad1d56_9.exception = .yes) ∧
    (review check_57107dad1d56_9 e = ordinary check_57107dad1d56_9.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_57107dad1d56_9.exception = .no ∧ e.happened check_57107dad1d56_9.action = .yes) :=
  ⟨exception_iff check_57107dad1d56_9 e, main_iff check_57107dad1d56_9 e⟩
example : tests check_57107dad1d56_9 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第十六条（节选）　禁止超限超载货物运输车辆在公路上行驶，但获得许可的载运不可解体物品的超限运输（简称大件运输）车辆除外。
禁止事项明示除外核对
-/
def check_11747e6df200_16 : Rule :=
  ⟨"", .ban, "超限超载货物运输车辆在公路上行驶", "获得许可的载运不可解体物品的超限运输（简称大件运输）车辆"⟩
theorem rule_11747e6df200_16 (e : Evidence) :
    (review check_11747e6df200_16 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_11747e6df200_16.exception = .yes) ∧
    (review check_11747e6df200_16 e = ordinary check_11747e6df200_16.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_11747e6df200_16.exception = .no ∧ e.happened check_11747e6df200_16.action = .yes) :=
  ⟨exception_iff check_11747e6df200_16 e, main_iff check_11747e6df200_16 e⟩
example : tests check_11747e6df200_16 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第二十一条（节选）　省黄帝陵文化园区管理委员会应当向社会公众展示黄帝陵相关文物、藏品等文化资源，但特殊保护的除外。
义务事项明示除外核对
-/
def check_8a1329c7f4f4_21 : Rule :=
  ⟨"省黄帝陵文化园区管理委员会", .duty, "向社会公众展示黄帝陵相关文物、藏品等文化资源", "特殊保护的"⟩
theorem rule_8a1329c7f4f4_21 (e : Evidence) :
    (review check_8a1329c7f4f4_21 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_8a1329c7f4f4_21.exception = .yes) ∧
    (review check_8a1329c7f4f4_21 e = ordinary check_8a1329c7f4f4_21.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_8a1329c7f4f4_21.exception = .no ∧ e.happened check_8a1329c7f4f4_21.action = .yes) :=
  ⟨exception_iff check_8a1329c7f4f4_21 e, main_iff check_8a1329c7f4f4_21 e⟩
example : tests check_8a1329c7f4f4_21 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
