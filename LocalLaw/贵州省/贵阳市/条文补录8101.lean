import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《贵阳市产业工人队伍服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060d399bd0189
原文节选
第十九条（节选）　企业与职工一方依法开展工资集体协商，可以将产业工人参加在职培训期间的工资事项纳入集体协商范围，
将字限定与同案行为核对
-/
def check_4877aba88b40_19 : Rule :=
  ⟨"企业与职工一方依法开展工资集体协商，", true, .object, "产业工人参加在职培训期间的工资事项", "纳入", "集体协商范围"⟩
theorem rule_4877aba88b40_19 (e : Evidence) :
    review check_4877aba88b40_19 e = .matched ↔ confirmed check_4877aba88b40_19 e :=
  matched_iff check_4877aba88b40_19 e
example : tests check_4877aba88b40_19 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵阳市南明河保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee
原文节选
第十三条（节选）　南明河干流、支流的水电站应当将生态用水调度纳入日常运行调度规程，
将字限定与同案行为核对
-/
def check_2ff558437581_13 : Rule :=
  ⟨"南明河干流、支流的水电站", false, .object, "生态用水调度", "纳入", "日常运行调度规程"⟩
theorem rule_2ff558437581_13 (e : Evidence) :
    review check_2ff558437581_13 e = .matched ↔ confirmed check_2ff558437581_13 e :=
  matched_iff check_2ff558437581_13 e
example : tests check_2ff558437581_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第三十条（节选）　城市轨道交通运营单位应当对从业人员进行安全教育和业务技能培训，
对字限定与同案行为核对
-/
def check_eb030e4753ed_30 : Rule :=
  ⟨"城市轨道交通运营单位", false, .regarding, "从业人员", "进行", "安全教育和业务技能培训"⟩
theorem rule_eb030e4753ed_30 (e : Evidence) :
    review check_eb030e4753ed_30 e = .matched ↔ confirmed check_eb030e4753ed_30 e :=
  matched_iff check_eb030e4753ed_30 e
example : tests check_eb030e4753ed_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第四十一条（节选）　经市人民政府批准，规划确定的城市轨道交通及其配套设施范围内的土地，城市轨道交通运营单位可以通过作价出资方式取得土地使用权，
通过字限定与同案行为核对
-/
def check_eb030e4753ed_41 : Rule :=
  ⟨"经市人民政府批准，规划确定的城市轨道交通及其配套设施范围内的土地，城市轨道交通运营单位", true, .channel, "作价出资方式", "取得", "土地使用权"⟩
theorem rule_eb030e4753ed_41 (e : Evidence) :
    review check_eb030e4753ed_41 e = .matched ↔ confirmed check_eb030e4753ed_41 e :=
  matched_iff check_eb030e4753ed_41 e
example : tests check_eb030e4753ed_41 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole] := by rfl

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第二十一条（节选）　殡葬管理机构应当对遗体火化后骨灰处置进行跟踪管理，
对字限定与同案行为核对
-/
def check_db227fe0cec8_21 : Rule :=
  ⟨"殡葬管理机构", false, .regarding, "遗体火化后骨灰处置", "进行", "跟踪管理"⟩
theorem rule_db227fe0cec8_21 (e : Evidence) :
    review check_db227fe0cec8_21 e = .matched ↔ confirmed check_db227fe0cec8_21 e :=
  matched_iff check_db227fe0cec8_21 e
example : tests check_db227fe0cec8_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文节选
第十七条（节选）　需要水库供水的单位和个人，应当与水库管理单位订立供用水合同，
与字限定与同案行为核对
-/
def check_b13b2f2ff1ec_17 : Rule :=
  ⟨"需要水库供水的单位和个人，", false, .withParty, "水库管理单位", "订立", "供用水合同"⟩
theorem rule_b13b2f2ff1ec_17 (e : Evidence) :
    review check_b13b2f2ff1ec_17 e = .matched ↔ confirmed check_b13b2f2ff1ec_17 e :=
  matched_iff check_b13b2f2ff1ec_17 e
example : tests check_b13b2f2ff1ec_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文节选
第二十一条（节选）　高新区管委会应当对高新区内需申报认定高新技术的企业提供服务，
对字限定与同案行为核对
-/
def check_fbb5fd33cf3d_21 : Rule :=
  ⟨"高新区管委会", false, .regarding, "高新区内需申报认定高新技术的企业", "提供", "服务"⟩
theorem rule_fbb5fd33cf3d_21 (e : Evidence) :
    review check_fbb5fd33cf3d_21 e = .matched ↔ confirmed check_fbb5fd33cf3d_21 e :=
  matched_iff check_fbb5fd33cf3d_21 e
example : tests check_fbb5fd33cf3d_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
