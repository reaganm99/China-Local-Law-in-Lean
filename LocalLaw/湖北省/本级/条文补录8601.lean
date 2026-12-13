import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第十七条（节选）　改革方案应当向社会公布，但涉及国家秘密和商业秘密的除外。
义务事项明示除外核对
-/
def check_48e33b1633c8_17 : Rule :=
  ⟨"改革方案", .duty, "向社会公布", "涉及国家秘密和商业秘密的"⟩
theorem rule_48e33b1633c8_17 (e : Evidence) :
    (review check_48e33b1633c8_17 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_48e33b1633c8_17.exception = .yes) ∧
    (review check_48e33b1633c8_17 e = ordinary check_48e33b1633c8_17.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_48e33b1633c8_17.exception = .no ∧ e.happened check_48e33b1633c8_17.action = .yes) :=
  ⟨exception_iff check_48e33b1633c8_17 e, main_iff check_48e33b1633c8_17 e⟩
example : tests check_48e33b1633c8_17 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第三十一条（节选）　除遇不可抗力和紧急情况外，因故闭馆或者更改开放时间的，应当至少提前七日公告。
义务事项明示除外核对
-/
def check_50741d75a530_31 : Rule :=
  ⟨"因故闭馆或者更改开放时间的，", .duty, "至少提前七日公告", "遇不可抗力和紧急情况"⟩
theorem rule_50741d75a530_31 (e : Evidence) :
    (review check_50741d75a530_31 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_50741d75a530_31.exception = .yes) ∧
    (review check_50741d75a530_31 e = ordinary check_50741d75a530_31.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_50741d75a530_31.exception = .no ∧ e.happened check_50741d75a530_31.action = .yes) :=
  ⟨exception_iff check_50741d75a530_31 e, main_iff check_50741d75a530_31 e⟩
example : tests check_50741d75a530_31 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第十八条（节选）　禁止利用行政手段、行业权力强行征订报刊书籍或者强制投保。国家规定强制保险的除外。
禁止事项明示除外核对
-/
def check_b9f8042eab38_18 : Rule :=
  ⟨"", .ban, "利用行政手段、行业权力强行征订报刊书籍或者强制投保", "国家规定强制保险的"⟩
theorem rule_b9f8042eab38_18 (e : Evidence) :
    (review check_b9f8042eab38_18 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_b9f8042eab38_18.exception = .yes) ∧
    (review check_b9f8042eab38_18 e = ordinary check_b9f8042eab38_18.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_b9f8042eab38_18.exception = .no ∧ e.happened check_b9f8042eab38_18.action = .yes) :=
  ⟨exception_iff check_b9f8042eab38_18 e, main_iff check_b9f8042eab38_18 e⟩
example : tests check_b9f8042eab38_18 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第四十八条（节选）　具备岸电使用条件的船舶靠港应当按照国家规定使用岸电，但是使用清洁低碳能源的除外。
义务事项明示除外核对
-/
def check_5be3f7717b57_48 : Rule :=
  ⟨"具备岸电使用条件的船舶靠港", .duty, "按照国家规定使用岸电", "使用清洁低碳能源的"⟩
theorem rule_5be3f7717b57_48 (e : Evidence) :
    (review check_5be3f7717b57_48 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_5be3f7717b57_48.exception = .yes) ∧
    (review check_5be3f7717b57_48 e = ordinary check_5be3f7717b57_48.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_5be3f7717b57_48.exception = .no ∧ e.happened check_5be3f7717b57_48.action = .yes) :=
  ⟨exception_iff check_5be3f7717b57_48 e, main_iff check_5be3f7717b57_48 e⟩
example : tests check_5be3f7717b57_48 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第三十条（节选）　长江干流岸线三公里范围内和重要支流岸线一公里范围内不得新建、改建、扩建尾矿库，但是以提升安全、生态环境保护水平为目的的改建除外。
禁止事项明示除外核对
-/
def check_aada10e7d458_30 : Rule :=
  ⟨"长江干流岸线三公里范围内和重要支流岸线一公里范围内", .ban, "新建、改建、扩建尾矿库", "以提升安全、生态环境保护水平为目的的改建"⟩
theorem rule_aada10e7d458_30 (e : Evidence) :
    (review check_aada10e7d458_30 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_aada10e7d458_30.exception = .yes) ∧
    (review check_aada10e7d458_30 e = ordinary check_aada10e7d458_30.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_aada10e7d458_30.exception = .no ∧ e.happened check_aada10e7d458_30.action = .yes) :=
  ⟨exception_iff check_aada10e7d458_30 e, main_iff check_aada10e7d458_30 e⟩
example : tests check_aada10e7d458_30 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第二十一条（节选）　位于航道及其上游支流上的水工程，应当在规划、工程可行性研究、设计、施工和调度运行中统筹考虑下游航道设计最低通航水位所需的下泄流量，但水文条件超出实际标准的除外。
义务事项明示除外核对
-/
def check_9e49b8e8a7f1_21 : Rule :=
  ⟨"位于航道及其上游支流上的水工程，", .duty, "在规划、工程可行性研究、设计、施工和调度运行中统筹考虑下游航道设计最低通航水位所需的下泄流量", "水文条件超出实际标准的"⟩
theorem rule_9e49b8e8a7f1_21 (e : Evidence) :
    (review check_9e49b8e8a7f1_21 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_9e49b8e8a7f1_21.exception = .yes) ∧
    (review check_9e49b8e8a7f1_21 e = ordinary check_9e49b8e8a7f1_21.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_9e49b8e8a7f1_21.exception = .no ∧ e.happened check_9e49b8e8a7f1_21.action = .yes) :=
  ⟨exception_iff check_9e49b8e8a7f1_21 e, main_iff check_9e49b8e8a7f1_21 e⟩
example : tests check_9e49b8e8a7f1_21 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第二十九条（节选）　除特殊保护需要外，石家河遗址出土文物应当及时向社会公众展示。
义务事项明示除外核对
-/
def check_a11a0060db5d_29 : Rule :=
  ⟨"石家河遗址出土文物", .duty, "及时向社会公众展示", "特殊保护需要"⟩
theorem rule_a11a0060db5d_29 (e : Evidence) :
    (review check_a11a0060db5d_29 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_a11a0060db5d_29.exception = .yes) ∧
    (review check_a11a0060db5d_29 e = ordinary check_a11a0060db5d_29.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_a11a0060db5d_29.exception = .no ∧ e.happened check_a11a0060db5d_29.action = .yes) :=
  ⟨exception_iff check_a11a0060db5d_29 e, main_iff check_a11a0060db5d_29 e⟩
example : tests check_a11a0060db5d_29 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第二十九条（节选）　投递的快件注明为易碎品及外包装出现明显破损等异常情况的，快递企业应当告知收件人先验收内件再签收。快递企业与寄件人另有约定的除外。
义务事项明示除外核对
-/
def check_2c9507505cfe_29 : Rule :=
  ⟨"投递的快件注明为易碎品及外包装出现明显破损等异常情况的，快递企业", .duty, "告知收件人先验收内件再签收", "快递企业与寄件人另有约定的"⟩
theorem rule_2c9507505cfe_29 (e : Evidence) :
    (review check_2c9507505cfe_29 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_2c9507505cfe_29.exception = .yes) ∧
    (review check_2c9507505cfe_29 e = ordinary check_2c9507505cfe_29.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_2c9507505cfe_29.exception = .no ∧ e.happened check_2c9507505cfe_29.action = .yes) :=
  ⟨exception_iff check_2c9507505cfe_29 e, main_iff check_2c9507505cfe_29 e⟩
example : tests check_2c9507505cfe_29 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
