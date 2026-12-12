import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第四十一条（节选）　没有法律法规政策依据，任何单位和个人不得强制或者变相强制创新创业主体参加考核、评比、评优、会议、培训、考试等活动。
直接禁止行为
-/
def check_ca920355f6b8_41 : Rule := ⟨.direct, "没有法律法规政策依据，任何单位和个人", "", "强制或者变相强制创新创业主体参加考核、评比、评优、会议、培训、考试等活动"⟩
theorem rule_ca920355f6b8_41 (e : Evidence) :
    review check_ca920355f6b8_41 e = .conflict ↔ conflictFacts check_ca920355f6b8_41 e :=
  conflict_iff check_ca920355f6b8_41 e
example : tests check_ca920355f6b8_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第十七条（节选）　中心城区城市道路两侧的临街建（构）筑物门窗、阳台、平台、观景台、天台或者外走廊不得堆放、吊挂、张贴有碍市容的物品。
直接禁止行为
-/
def check_e4f9fb83b21e_17 : Rule := ⟨.direct, "中心城区城市道路两侧的临街建（构）筑物门窗、阳台、平台、观景台、天台或者外走廊", "", "堆放、吊挂、张贴有碍市容的物品"⟩
theorem rule_e4f9fb83b21e_17 (e : Evidence) :
    review check_e4f9fb83b21e_17 e = .conflict ↔ conflictFacts check_e4f9fb83b21e_17 e :=
  conflict_iff check_e4f9fb83b21e_17 e
example : tests check_e4f9fb83b21e_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第二十一条（节选）　临街和市政广场周边的商场、商店、餐馆等不得超出门窗和外墙占用户外场地进行摆卖、摆放、堆放、展示、作业、促销、宣传等活动。
直接禁止行为
-/
def check_e4f9fb83b21e_21 : Rule := ⟨.direct, "临街和市政广场周边的商场、商店、餐馆等", "", "超出门窗和外墙占用户外场地进行摆卖、摆放、堆放、展示、作业、促销、宣传等活动"⟩
theorem rule_e4f9fb83b21e_21 (e : Evidence) :
    review check_e4f9fb83b21e_21 e = .conflict ↔ conflictFacts check_e4f9fb83b21e_21 e :=
  conflict_iff check_e4f9fb83b21e_21 e
example : tests check_e4f9fb83b21e_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第三十三条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_e4f9fb83b21e_33 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_e4f9fb83b21e_33 (e : Evidence) :
    review check_e4f9fb83b21e_33 e = .conflict ↔ conflictFacts check_e4f9fb83b21e_33 e :=
  conflict_iff check_e4f9fb83b21e_33 e
example : tests check_e4f9fb83b21e_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第四十二条（节选）　禁止随意倾倒、抛撒、堆放或者焚烧生活垃圾。
直接禁止行为
-/
def check_e4f9fb83b21e_42 : Rule := ⟨.direct, "", "", "随意倾倒、抛撒、堆放或者焚烧生活垃圾"⟩
theorem rule_e4f9fb83b21e_42 (e : Evidence) :
    review check_e4f9fb83b21e_42 e = .conflict ↔ conflictFacts check_e4f9fb83b21e_42 e :=
  conflict_iff check_e4f9fb83b21e_42 e
example : tests check_e4f9fb83b21e_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第三十一条（节选）　禁止以歪曲、贬损、丑化、低俗化等方式利用红色资源。
直接禁止行为
-/
def check_dc5c40e35aa3_31 : Rule := ⟨.direct, "", "", "以歪曲、贬损、丑化、低俗化等方式利用红色资源"⟩
theorem rule_dc5c40e35aa3_31 (e : Evidence) :
    review check_dc5c40e35aa3_31 e = .conflict ↔ conflictFacts check_dc5c40e35aa3_31 e :=
  conflict_iff check_dc5c40e35aa3_31 e
example : tests check_dc5c40e35aa3_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
