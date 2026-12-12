import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文节选
第二十五条（节选）　市、县(区)人民政府可以组织环境保护等相关主管部门建立联合防治工作机制，
可选组织及规划
-/
def check_2b5c4e9dd3b9_25 : Rule := ⟨"市、县(区)人民政府", none, none, .organization, "组织", "环境保护等相关主管部门建立联合防治工作机制"⟩
theorem rule_2b5c4e9dd3b9_25 (e : Evidence) (c : Claim) :
    review check_2b5c4e9dd3b9_25 e c = .supported ↔ supported check_2b5c4e9dd3b9_25 e c :=
  supported_iff check_2b5c4e9dd3b9_25 e c
example : tests check_2b5c4e9dd3b9_25 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第十条（节选）　农村村民申请住房建设因规划实施、古建筑保护、文物保护等不能原址重建的，原有住房、宅基地经依法处置后，可以申请新的宅基地建房。
可选申请及提议
-/
def check_62e80ebdc2cd_10 : Rule := ⟨"农村村民申请住房建设因规划实施、古建筑保护、文物保护等不能原址重建的，原有住房、宅基地经依法处置后，", none, none, .request, "申请", "新的宅基地建房"⟩
theorem rule_62e80ebdc2cd_10 (e : Evidence) (c : Claim) :
    review check_62e80ebdc2cd_10 e c = .supported ↔ supported check_62e80ebdc2cd_10 e c :=
  supported_iff check_62e80ebdc2cd_10 e c
example : tests check_62e80ebdc2cd_10 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第十四条（节选）　必要时，可以邀请省人民代表大会有关的专门委员会或者常务委员会工作机构参与法规起草论证。
可选委托、授权及邀请
-/
def check_f74f5f7998ea_14 : Rule := ⟨"必要时，", some "必要时", none, .entrust, "邀请", "省人民代表大会有关的专门委员会或者常务委员会工作机构参与法规起草论证"⟩
theorem rule_f74f5f7998ea_14 (e : Evidence) (c : Claim) :
    review check_f74f5f7998ea_14 e c = .supported ↔ supported check_f74f5f7998ea_14 e c :=
  supported_iff check_f74f5f7998ea_14 e c
example : tests check_f74f5f7998ea_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第十八条（节选）　专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_f74f5f7998ea_18 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_f74f5f7998ea_18 (e : Evidence) (c : Claim) :
    review check_f74f5f7998ea_18 e c = .supported ↔ supported check_f74f5f7998ea_18 e c :=
  supported_iff check_f74f5f7998ea_18 e c
example : tests check_f74f5f7998ea_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第十九条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_f74f5f7998ea_19 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_f74f5f7998ea_19 (e : Evidence) (c : Claim) :
    review check_f74f5f7998ea_19 e c = .supported ↔ supported check_f74f5f7998ea_19 e c :=
  supported_iff check_f74f5f7998ea_19 e c
example : tests check_f74f5f7998ea_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_f74f5f7998ea_24 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_f74f5f7998ea_24 (e : Evidence) (c : Claim) :
    review check_f74f5f7998ea_24 e c = .supported ↔ supported check_f74f5f7998ea_24 e c :=
  supported_iff check_f74f5f7998ea_24 e c
example : tests check_f74f5f7998ea_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第二十六条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见作进一步审议，
可选委托、授权及邀请
-/
def check_f74f5f7998ea_26 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见作进一步审议"⟩
theorem rule_f74f5f7998ea_26 (e : Evidence) (c : Claim) :
    review check_f74f5f7998ea_26 e c = .supported ↔ supported check_f74f5f7998ea_26 e c :=
  supported_iff check_f74f5f7998ea_26 e c
example : tests check_f74f5f7998ea_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第三十四条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_f74f5f7998ea_34 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_f74f5f7998ea_34 (e : Evidence) (c : Claim) :
    review check_f74f5f7998ea_34 e c = .supported ↔ supported check_f74f5f7998ea_34 e c :=
  supported_iff check_f74f5f7998ea_34 e c
example : tests check_f74f5f7998ea_34 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第四十五条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_f74f5f7998ea_45 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_f74f5f7998ea_45 (e : Evidence) (c : Claim) :
    review check_f74f5f7998ea_45 e c = .supported ↔ supported check_f74f5f7998ea_45 e c :=
  supported_iff check_f74f5f7998ea_45 e c
example : tests check_f74f5f7998ea_45 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
