import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《益阳市中心城区资江两岸风貌管控若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b4b04974b2c7d
原文节选
第六条（节选）　中心城区资江两岸建筑后退距离应当符合相关规范的要求，
正向行为及其限定核对
-/
def check_f82e0f3bdfe6_6 : Rule :=
  ⟨"中心城区资江两岸建筑后退距离", .duty, none, "符合", "相关规范的要求"⟩
theorem rule_f82e0f3bdfe6_6 (e : Evidence) :
    review check_f82e0f3bdfe6_6 e = .fulfilled ∨ review check_f82e0f3bdfe6_6 e = .exercised ∨
      review check_f82e0f3bdfe6_6 e = .prohibited ↔ occurred check_f82e0f3bdfe6_6 e :=
  event_iff check_f82e0f3bdfe6_6 e
example : tests check_f82e0f3bdfe6_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《益阳市中心城区资江两岸风貌管控若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b4b04974b2c7d
原文节选
第十条（节选）　白鹿寺、裴公亭、五马坊牧师楼、龙洲书院、斗魁塔、三台塔等文物古迹和石码头历史文化街区、东门口历史文化街区以及历史建筑的风貌应当保持传统风格和历史原貌，
正向行为及其限定核对
-/
def check_f82e0f3bdfe6_10 : Rule :=
  ⟨"白鹿寺、裴公亭、五马坊牧师楼、龙洲书院、斗魁塔、三台塔等文物古迹和石码头历史文化街区、东门口历史文化街区以及历史建筑的风貌", .duty, none, "保持", "传统风格和历史原貌"⟩
theorem rule_f82e0f3bdfe6_10 (e : Evidence) :
    review check_f82e0f3bdfe6_10 e = .fulfilled ∨ review check_f82e0f3bdfe6_10 e = .exercised ∨
      review check_f82e0f3bdfe6_10 e = .prohibited ↔ occurred check_f82e0f3bdfe6_10 e :=
  event_iff check_f82e0f3bdfe6_10 e
example : tests check_f82e0f3bdfe6_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文节选
第十条（节选）　市城市规划区山体水体保护规划应当确定山体水体保护名录、保护级别、保护范围和保护措施。
正向行为及其限定核对
-/
def check_0aa0c0866e5c_10 : Rule :=
  ⟨"市城市规划区山体水体保护规划", .duty, none, "确定", "山体水体保护名录、保护级别、保护范围和保护措施"⟩
theorem rule_0aa0c0866e5c_10 (e : Evidence) :
    review check_0aa0c0866e5c_10 e = .fulfilled ∨ review check_0aa0c0866e5c_10 e = .exercised ∨
      review check_0aa0c0866e5c_10 e = .prohibited ↔ occurred check_0aa0c0866e5c_10 e :=
  event_iff check_0aa0c0866e5c_10 e
example : tests check_0aa0c0866e5c_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第九条（节选）　村民委员会、居民委员会应当协助做好扬尘污染防治相关工作，
正向行为及其限定核对
-/
def check_729396205fcc_9 : Rule :=
  ⟨"村民委员会、居民委员会", .duty, none, "协助", "做好扬尘污染防治相关工作"⟩
theorem rule_729396205fcc_9 (e : Evidence) :
    review check_729396205fcc_9 e = .fulfilled ∨ review check_729396205fcc_9 e = .exercised ∨
      review check_729396205fcc_9 e = .prohibited ↔ occurred check_729396205fcc_9 e :=
  event_iff check_729396205fcc_9 e
example : tests check_729396205fcc_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第二十五条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭或者其他措施防止物料遗撒造成扬尘污染。
正向行为及其限定核对
-/
def check_729396205fcc_25 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆", .duty, none, "采取", "密闭或者其他措施防止物料遗撒造成扬尘污染"⟩
theorem rule_729396205fcc_25 (e : Evidence) :
    review check_729396205fcc_25 e = .fulfilled ∨ review check_729396205fcc_25 e = .exercised ∨
      review check_729396205fcc_25 e = .prohibited ↔ occurred check_729396205fcc_25 e :=
  event_iff check_729396205fcc_25 e
example : tests check_729396205fcc_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文节选
第六条（节选）　公民应当积极参与文明行为促进活动，
正向行为及其限定核对
-/
def check_9c19719dea49_6 : Rule :=
  ⟨"公民", .duty, (some "积极"), "参与", "文明行为促进活动"⟩
theorem rule_9c19719dea49_6 (e : Evidence) :
    review check_9c19719dea49_6 e = .fulfilled ∨ review check_9c19719dea49_6 e = .exercised ∨
      review check_9c19719dea49_6 e = .prohibited ↔ occurred check_9c19719dea49_6 e :=
  event_iff check_9c19719dea49_6 e
example : tests check_9c19719dea49_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
