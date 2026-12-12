import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第三条（节选）　主任可以委托副主任主持会议。
可选委托、授权及邀请
-/
def check_07f4f70e32f7_3 : Rule := ⟨"主任", none, none, .entrust, "委托", "副主任主持会议"⟩
theorem rule_07f4f70e32f7_3 (e : Evidence) (c : Claim) :
    review check_07f4f70e32f7_3 e c = .supported ↔ supported check_07f4f70e32f7_3 e c :=
  supported_iff check_07f4f70e32f7_3 e c
example : tests check_07f4f70e32f7_3 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第三十七条（节选）　历史文化名镇、名村所在地的村集体经济组织在坚持保护优先的原则下，可以设立相关市场主体，
可选组织及规划
-/
def check_1b54e1fab548_37 : Rule := ⟨"历史文化名镇、名村所在地的村集体经济组织在坚持保护优先的原则下，", none, none, .organization, "设立", "相关市场主体"⟩
theorem rule_1b54e1fab548_37 (e : Evidence) (c : Claim) :
    review check_1b54e1fab548_37 e c = .supported ↔ supported check_1b54e1fab548_37 e c :=
  supported_iff check_1b54e1fab548_37 e c
example : tests check_1b54e1fab548_37 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南昌市国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281853a15907
原文节选
第十七条（节选）　市人民代表大会常务委员会举行会议听取和审议年度计划执行情况的报告或者五年规划实施情况的中期评估报告时，可以要求市人民政府及有关部门负责人到会听取意见，
可选申请及提议
-/
def check_16199372f0d1_17 : Rule := ⟨"市人民代表大会常务委员会举行会议听取和审议年度计划执行情况的报告或者五年规划实施情况的中期评估报告时，", none, none, .request, "要求", "市人民政府及有关部门负责人到会听取意见"⟩
theorem rule_16199372f0d1_17 (e : Evidence) (c : Claim) :
    review check_16199372f0d1_17 e c = .supported ↔ supported check_16199372f0d1_17 e c :=
  supported_iff check_16199372f0d1_17 e c
example : tests check_16199372f0d1_17 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第八条（节选）　村（居）民委员会可以根据当地实际情况，组织制定饮用水水源保护的村规民约或者居民公约，
可选组织及规划
-/
def check_acf80030145a_8 : Rule := ⟨"村（居）民委员会", none, some "根据当地实际情况", .organization, "组织", "制定饮用水水源保护的村规民约或者居民公约"⟩
theorem rule_acf80030145a_8 (e : Evidence) (c : Claim) :
    review check_acf80030145a_8 e c = .supported ↔ supported check_acf80030145a_8 e c :=
  supported_iff check_acf80030145a_8 e c
example : tests check_acf80030145a_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
