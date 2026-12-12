import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文节选
第二十二条（节选）　对涉及利益关系重大调整或者社会普遍关注的重要法规草案，应当开展立法协商，
同一记录办理事项核对
-/
def check_e41234da860d_22 : Rule :=
  ⟨"对涉及利益关系重大调整或者社会普遍关注的重要法规草案，应当", false, .actCarryOut, "立法协商"⟩
theorem rule_e41234da860d_22 (e : Evidence) :
    review check_e41234da860d_22 e = .matched ↔ backed check_e41234da860d_22 e :=
  matched_iff check_e41234da860d_22 e
example : tests check_e41234da860d_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第四十二条（节选）　市、县（市、区）人民政府及有关部门应当建立差异化分类监管措施，
同一记录办理事项核对
-/
def check_3c6a2eefc720_42 : Rule :=
  ⟨"市、县（市、区）人民政府及有关部门应当", false, .actBuild, "差异化分类监管措施"⟩
theorem rule_3c6a2eefc720_42 (e : Evidence) :
    review check_3c6a2eefc720_42 e = .matched ↔ backed check_3c6a2eefc720_42 e :=
  matched_iff check_3c6a2eefc720_42 e
example : tests check_3c6a2eefc720_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第三十八条（节选）　饲养宠物应当遵守公共场所文明行为规范，
同一记录办理事项核对
-/
def check_9747cfaed074_38 : Rule :=
  ⟨"饲养宠物应当", false, .actObserve, "公共场所文明行为规范"⟩
theorem rule_9747cfaed074_38 (e : Evidence) :
    review check_9747cfaed074_38 e = .matched ↔ backed check_9747cfaed074_38 e :=
  matched_iff check_9747cfaed074_38 e
example : tests check_9747cfaed074_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第二十三条（节选）　燃气用户应当遵守安全用气规则，
同一记录办理事项核对
-/
def check_20b1da958355_23 : Rule :=
  ⟨"燃气用户应当", false, .actObserve, "安全用气规则"⟩
theorem rule_20b1da958355_23 (e : Evidence) :
    review check_20b1da958355_23 e = .matched ↔ backed check_20b1da958355_23 e :=
  matched_iff check_20b1da958355_23 e
example : tests check_20b1da958355_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第三十八条（节选）　燃气经营企业应当遵守有关安全生产的法律、法规，
同一记录办理事项核对
-/
def check_20b1da958355_38 : Rule :=
  ⟨"燃气经营企业应当", false, .actObserve, "有关安全生产的法律、法规"⟩
theorem rule_20b1da958355_38 (e : Evidence) :
    review check_20b1da958355_38 e = .matched ↔ backed check_20b1da958355_38 e :=
  matched_iff check_20b1da958355_38 e
example : tests check_20b1da958355_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《阜阳市餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f6f03911ebe
原文节选
第四条（节选）　餐饮服务提供者应当履行管理责任，
同一记录办理事项核对
-/
def check_b8af5bcee49b_4 : Rule :=
  ⟨"餐饮服务提供者应当", false, .actFulfill, "管理责任"⟩
theorem rule_b8af5bcee49b_4 (e : Evidence) :
    review check_b8af5bcee49b_4 e = .matched ↔ backed check_b8af5bcee49b_4 e :=
  matched_iff check_b8af5bcee49b_4 e
example : tests check_b8af5bcee49b_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第十二条（节选）　集中式饮用水水源应当划定保护区。
同一记录办理事项核对
-/
def check_52420e97313a_12 : Rule :=
  ⟨"集中式饮用水水源应当", false, .actDemarcate, "保护区"⟩
theorem rule_52420e97313a_12 (e : Evidence) :
    review check_52420e97313a_12 e = .matched ↔ backed check_52420e97313a_12 e :=
  matched_iff check_52420e97313a_12 e
example : tests check_52420e97313a_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第二十五条（节选）　市、县（市、区）人民政府生态环境、水行政、城乡建设等部门和水域管理机构以及供水单位，应当建立饮用水水源巡查制度，
同一记录办理事项核对
-/
def check_52420e97313a_25 : Rule :=
  ⟨"市、县（市、区）人民政府生态环境、水行政、城乡建设等部门和水域管理机构以及供水单位，应当", false, .actBuild, "饮用水水源巡查制度"⟩
theorem rule_52420e97313a_25 (e : Evidence) :
    review check_52420e97313a_25 e = .matched ↔ backed check_52420e97313a_25 e :=
  matched_iff check_52420e97313a_25 e
example : tests check_52420e97313a_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
