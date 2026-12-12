import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第十五条（节选）　历史文化名城保护规划应当单独编制并纳入城市总体规划，
并列行为核对
-/
def check_6327cbbf263b_15 : Rule := ⟨"历史文化名城保护规划", "单独编制", .none, "纳入城市总体规划"⟩
theorem rule_6327cbbf263b_15 (e : Evidence) :
    review check_6327cbbf263b_15 e = .met ↔ fulfilled check_6327cbbf263b_15 e :=
  met_iff check_6327cbbf263b_15 e
example : tests check_6327cbbf263b_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第二十三条（节选）　经依法批准在航道、行洪区、河湖调蓄区从事的清淤、疏浚等活动应当严格控制在批准的区域内，并采取有效措施，
并列行为核对
-/
def check_6c24c17b7428_23 : Rule := ⟨"经依法批准在航道、行洪区、河湖调蓄区从事的清淤、疏浚等活动", "严格控制在批准的区域内", .none, "采取有效措施"⟩
theorem rule_6c24c17b7428_23 (e : Evidence) :
    review check_6c24c17b7428_23 e = .met ↔ fulfilled check_6c24c17b7428_23 e :=
  met_iff check_6c24c17b7428_23 e
example : tests check_6c24c17b7428_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第二十七条（节选）　在核心区、缓冲区建设防洪抗旱等非生产经营设施的，应当事先征求保护区管理机构意见，依法报有关行政主管部门批准，并确保正常情况下不对保护区生态环境造成不利影响。
并列行为核对
-/
def check_6c24c17b7428_27 : Rule := ⟨"在核心区、缓冲区建设防洪抗旱等非生产经营设施的，", "事先征求保护区管理机构意见，依法报有关行政主管部门批准", .none, "确保正常情况下不对保护区生态环境造成不利影响"⟩
theorem rule_6c24c17b7428_27 (e : Evidence) :
    review check_6c24c17b7428_27 e = .met ↔ fulfilled check_6c24c17b7428_27 e :=
  met_iff check_6c24c17b7428_27 e
example : tests check_6c24c17b7428_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第四十四条（节选）　提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_0cdb35d78054_44 : Rule := ⟨"提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_0cdb35d78054_44 (e : Evidence) :
    review check_0cdb35d78054_44 e = .met ↔ fulfilled check_0cdb35d78054_44 e :=
  met_iff check_0cdb35d78054_44 e
example : tests check_0cdb35d78054_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《岳阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd
原文节选
第十九条（节选）　山体水体保护规划范围内经许可的建设项目，建设单位在施工时，应当严格保护施工场地周围的山体水体，并接受相关行政主管部门的监督。
并列行为核对
-/
def check_0a46cba3cfdc_19 : Rule := ⟨"山体水体保护规划范围内经许可的建设项目，建设单位在施工时，", "严格保护施工场地周围的山体水体", .none, "接受相关行政主管部门的监督"⟩
theorem rule_0a46cba3cfdc_19 (e : Evidence) :
    review check_0a46cba3cfdc_19 e = .met ↔ fulfilled check_0a46cba3cfdc_19 e :=
  met_iff check_0a46cba3cfdc_19 e
example : tests check_0a46cba3cfdc_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第三条（节选）　市、县（市、区）人民政府应当对大气环境质量负责，将扬尘污染防治工作纳入国民经济和社会发展规划，采取有效措施控制扬尘污染，并对扬尘污染防治工作进行考核。
并列行为核对
-/
def check_0aa6eda68f80_3 : Rule := ⟨"市、县（市、区）人民政府", "对大气环境质量负责，将扬尘污染防治工作纳入国民经济和社会发展规划，采取有效措施控制扬尘污染", .none, "对扬尘污染防治工作进行考核"⟩
theorem rule_0aa6eda68f80_3 (e : Evidence) :
    review check_0aa6eda68f80_3 e = .met ↔ fulfilled check_0aa6eda68f80_3 e :=
  met_iff check_0aa6eda68f80_3 e
example : tests check_0aa6eda68f80_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第二十三条（节选）　码头、填埋场和消纳场应当实施分区作业，并采取密闭、围挡、遮盖、清扫、洒水和冲洗离场车辆等有效防尘措施。
并列行为核对
-/
def check_0aa6eda68f80_23 : Rule := ⟨"码头、填埋场和消纳场", "实施分区作业", .none, "采取密闭、围挡、遮盖、清扫、洒水和冲洗离场车辆等有效防尘措施"⟩
theorem rule_0aa6eda68f80_23 (e : Evidence) :
    review check_0aa6eda68f80_23 e = .met ↔ fulfilled check_0aa6eda68f80_23 e :=
  met_iff check_0aa6eda68f80_23 e
example : tests check_0aa6eda68f80_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第二十六条（节选）　施工便道应当进行硬化并做到无明显积尘。
并列行为核对
-/
def check_0aa6eda68f80_26 : Rule := ⟨"施工便道", "进行硬化", .none, "做到无明显积尘"⟩
theorem rule_0aa6eda68f80_26 (e : Evidence) :
    review check_0aa6eda68f80_26 e = .met ↔ fulfilled check_0aa6eda68f80_26 e :=
  met_iff check_0aa6eda68f80_26 e
example : tests check_0aa6eda68f80_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
