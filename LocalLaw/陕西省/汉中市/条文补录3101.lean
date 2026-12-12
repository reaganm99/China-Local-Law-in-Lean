import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第二十四条（节选）　决定收取机动车辆场地占用费的，收取的场地占用费属于全体业主共有，业主委员会或者物业管理委员会可以委托物业服务人代为收取。
可选委托、授权及邀请
-/
def check_6e1c84881818_24 : Rule := ⟨"决定收取机动车辆场地占用费的，收取的场地占用费属于全体业主共有，业主委员会或者物业管理委员会", none, none, .entrust, "委托", "物业服务人代为收取"⟩
theorem rule_6e1c84881818_24 (e : Evidence) (c : Claim) :
    review check_6e1c84881818_24 e c = .supported ↔ supported check_6e1c84881818_24 e c :=
  supported_iff check_6e1c84881818_24 e c
example : tests check_6e1c84881818_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第二十条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_38e1a8e9af7a_20 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_38e1a8e9af7a_20 (e : Evidence) (c : Claim) :
    review check_38e1a8e9af7a_20 e c = .supported ↔ supported check_38e1a8e9af7a_20 e c :=
  supported_iff check_38e1a8e9af7a_20 e c
example : tests check_38e1a8e9af7a_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第二十六条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_38e1a8e9af7a_26 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_38e1a8e9af7a_26 (e : Evidence) (c : Claim) :
    review check_38e1a8e9af7a_26 e c = .supported ↔ supported check_38e1a8e9af7a_26 e c :=
  supported_iff check_38e1a8e9af7a_26 e c
example : tests check_38e1a8e9af7a_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第二十九条（节选）　有关的工作委员会对列入常务委员会会议议程的法规案可以进行审查，
可选办理方式
-/
def check_38e1a8e9af7a_29 : Rule := ⟨"有关的工作委员会对列入常务委员会会议议程的法规案", none, none, .method, "进行", "审查"⟩
theorem rule_38e1a8e9af7a_29 (e : Evidence) (c : Claim) :
    review check_38e1a8e9af7a_29 e c = .supported ↔ supported check_38e1a8e9af7a_29 e c :=
  supported_iff check_38e1a8e9af7a_29 e c
example : tests check_38e1a8e9af7a_29 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第四十条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_38e1a8e9af7a_40 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_38e1a8e9af7a_40 (e : Evidence) (c : Claim) :
    review check_38e1a8e9af7a_40 e c = .supported ↔ supported check_38e1a8e9af7a_40 e c :=
  supported_iff check_38e1a8e9af7a_40 e c
example : tests check_38e1a8e9af7a_40 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第四十七条（节选）　列入省人民代表大会常务委员会会议议程报请批准的市地方性法规，在批准决定草案交付表决前，市人民代表大会及其常务委员会可以依法要求撤回。
可选申请及提议
-/
def check_38e1a8e9af7a_47 : Rule := ⟨"列入省人民代表大会常务委员会会议议程报请批准的市地方性法规，在批准决定草案交付表决前，市人民代表大会及其常务委员会", none, some "依法", .request, "要求", "撤回"⟩
theorem rule_38e1a8e9af7a_47 (e : Evidence) (c : Claim) :
    review check_38e1a8e9af7a_47 e c = .supported ↔ supported check_38e1a8e9af7a_47 e c :=
  supported_iff check_38e1a8e9af7a_47 e c
example : tests check_38e1a8e9af7a_47 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第八条（节选）　对汉中藤编资源集中、特色鲜明、形式和内涵保持完整的特定区域，市、县（区）文化主管部门可以制定专项保护规划，
可选组织及规划
-/
def check_b990a0f55b61_8 : Rule := ⟨"对汉中藤编资源集中、特色鲜明、形式和内涵保持完整的特定区域，市、县（区）文化主管部门", none, none, .organization, "制定", "专项保护规划"⟩
theorem rule_b990a0f55b61_8 (e : Evidence) (c : Claim) :
    review check_b990a0f55b61_8 e c = .supported ↔ supported check_b990a0f55b61_8 e c :=
  supported_iff check_b990a0f55b61_8 e c
example : tests check_b990a0f55b61_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
