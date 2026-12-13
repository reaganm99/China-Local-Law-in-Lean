import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第二十一条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等易产生扬尘污染物料的车辆，应当安装定位装置、密闭运输，
正向行为及其限定核对
-/
def check_9ac9a2dbc9d8_21 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等易产生扬尘污染物料的车辆，", .duty, none, "安装", "定位装置、密闭运输"⟩
theorem rule_9ac9a2dbc9d8_21 (e : Evidence) :
    review check_9ac9a2dbc9d8_21 e = .fulfilled ∨ review check_9ac9a2dbc9d8_21 e = .exercised ∨
      review check_9ac9a2dbc9d8_21 e = .prohibited ↔ occurred check_9ac9a2dbc9d8_21 e :=
  event_iff check_9ac9a2dbc9d8_21 e
example : tests check_9ac9a2dbc9d8_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第二十二条（节选）　建筑建材、物流运输、邮政快递、信息网络等企业及其员工应当严格遵守法律法规以及行业管理规定，
正向行为及其限定核对
-/
def check_5a029a726531_22 : Rule :=
  ⟨"建筑建材、物流运输、邮政快递、信息网络等企业及其员工", .duty, (some "严格"), "遵守", "法律法规以及行业管理规定"⟩
theorem rule_5a029a726531_22 (e : Evidence) :
    review check_5a029a726531_22 e = .fulfilled ∨ review check_5a029a726531_22 e = .exercised ∨
      review check_5a029a726531_22 e = .prohibited ↔ occurred check_5a029a726531_22 e :=
  event_iff check_5a029a726531_22 e
example : tests check_5a029a726531_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文节选
第十一条（节选）　武当山古建筑的内部陈设应当符合历史原状，
正向行为及其限定核对
-/
def check_9e6c0abf6ecb_11 : Rule :=
  ⟨"武当山古建筑的内部陈设", .duty, none, "符合", "历史原状"⟩
theorem rule_9e6c0abf6ecb_11 (e : Evidence) :
    review check_9e6c0abf6ecb_11 e = .fulfilled ∨ review check_9e6c0abf6ecb_11 e = .exercised ∨
      review check_9e6c0abf6ecb_11 e = .prohibited ↔ occurred check_9e6c0abf6ecb_11 e :=
  event_iff check_9e6c0abf6ecb_11 e
example : tests check_9e6c0abf6ecb_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文节选
第二十条（节选）　有关单位和个人在宗教活动场所内设立游客服务网点，应当征得宗教活动场所和古建筑群所在地文物行政部门及宗教事务部门同意。
正向行为及其限定核对
-/
def check_9e6c0abf6ecb_20 : Rule :=
  ⟨"有关单位和个人在宗教活动场所内设立游客服务网点，", .duty, none, "征得", "宗教活动场所和古建筑群所在地文物行政部门及宗教事务部门同意"⟩
theorem rule_9e6c0abf6ecb_20 (e : Evidence) :
    review check_9e6c0abf6ecb_20 e = .fulfilled ∨ review check_9e6c0abf6ecb_20 e = .exercised ∨
      review check_9e6c0abf6ecb_20 e = .prohibited ↔ occurred check_9e6c0abf6ecb_20 e :=
  event_iff check_9e6c0abf6ecb_20 e
example : tests check_9e6c0abf6ecb_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第十八条（节选）　从事燃气经营活动，应当符合国家、湖北省规定的条件，
正向行为及其限定核对
-/
def check_0a8b83b4af27_18 : Rule :=
  ⟨"从事燃气经营活动，", .duty, none, "符合", "国家、湖北省规定的条件"⟩
theorem rule_0a8b83b4af27_18 (e : Evidence) :
    review check_0a8b83b4af27_18 e = .fulfilled ∨ review check_0a8b83b4af27_18 e = .exercised ∨
      review check_0a8b83b4af27_18 e = .prohibited ↔ occurred check_0a8b83b4af27_18 e :=
  event_iff check_0a8b83b4af27_18 e
example : tests check_0a8b83b4af27_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文节选
第七条（节选）　绿松石采矿权人应当承担资源管护、生态环境保护、安全生产、水土保持、矿山地质灾害防治和矿区生态修复的直接责任，
正向行为及其限定核对
-/
def check_b0528f446874_7 : Rule :=
  ⟨"绿松石采矿权人", .duty, none, "承担", "资源管护、生态环境保护、安全生产、水土保持、矿山地质灾害防治和矿区生态修复的直接责任"⟩
theorem rule_b0528f446874_7 (e : Evidence) :
    review check_b0528f446874_7 e = .fulfilled ∨ review check_b0528f446874_7 e = .exercised ∨
      review check_b0528f446874_7 e = .prohibited ↔ occurred check_b0528f446874_7 e :=
  event_iff check_b0528f446874_7 e
example : tests check_b0528f446874_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
