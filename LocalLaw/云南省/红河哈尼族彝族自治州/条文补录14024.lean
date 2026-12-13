import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第十八条（节选）　生态环境、水利、水文等有关部门应当建立市、乡（镇）、行政村交接断面水体监测点，
正向行为及其限定核对
-/
def check_edd8197f25fa_18 : Rule :=
  ⟨"生态环境、水利、水文等有关部门", .duty, none, "建立", "市、乡（镇）、行政村交接断面水体监测点"⟩
theorem rule_edd8197f25fa_18 (e : Evidence) :
    review check_edd8197f25fa_18 e = .fulfilled ∨ review check_edd8197f25fa_18 e = .exercised ∨
      review check_edd8197f25fa_18 e = .prohibited ↔ occurred check_edd8197f25fa_18 e :=
  event_iff check_edd8197f25fa_18 e
example : tests check_edd8197f25fa_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第十九条（节选）　州水行政主管部门应当建立信息发布平台，
正向行为及其限定核对
-/
def check_edd8197f25fa_19 : Rule :=
  ⟨"州水行政主管部门", .duty, none, "建立", "信息发布平台"⟩
theorem rule_edd8197f25fa_19 (e : Evidence) :
    review check_edd8197f25fa_19 e = .fulfilled ∨ review check_edd8197f25fa_19 e = .exercised ∨
      review check_edd8197f25fa_19 e = .prohibited ↔ occurred check_edd8197f25fa_19 e :=
  event_iff check_edd8197f25fa_19 e
example : tests check_edd8197f25fa_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第二十条（节选）　各级人民政府应当加强三海保护管理范围内产业结构调整，
正向行为及其限定核对
-/
def check_edd8197f25fa_20 : Rule :=
  ⟨"各级人民政府", .duty, none, "加强", "三海保护管理范围内产业结构调整"⟩
theorem rule_edd8197f25fa_20 (e : Evidence) :
    review check_edd8197f25fa_20 e = .fulfilled ∨ review check_edd8197f25fa_20 e = .exercised ∨
      review check_edd8197f25fa_20 e = .prohibited ↔ occurred check_edd8197f25fa_20 e :=
  event_iff check_edd8197f25fa_20 e
example : tests check_edd8197f25fa_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第二十二条（节选）　村（居）民委员会应当协助乡镇人民政府、街道办事处全面排查本辖区内的留守儿童，
正向行为及其限定核对
-/
def check_641f3b59ba48_22 : Rule :=
  ⟨"村（居）民委员会", .duty, none, "协助", "乡镇人民政府、街道办事处全面排查本辖区内的留守儿童"⟩
theorem rule_641f3b59ba48_22 (e : Evidence) :
    review check_641f3b59ba48_22 e = .fulfilled ∨ review check_641f3b59ba48_22 e = .exercised ∨
      review check_641f3b59ba48_22 e = .prohibited ↔ occurred check_641f3b59ba48_22 e :=
  event_iff check_641f3b59ba48_22 e
example : tests check_641f3b59ba48_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第二十四条（节选）　州、县（市）人民政府应当加强非物质文化遗产保护工作队伍建设，
正向行为及其限定核对
-/
def check_9cd403870e4a_24 : Rule :=
  ⟨"州、县（市）人民政府", .duty, none, "加强", "非物质文化遗产保护工作队伍建设"⟩
theorem rule_9cd403870e4a_24 (e : Evidence) :
    review check_9cd403870e4a_24 e = .fulfilled ∨ review check_9cd403870e4a_24 e = .exercised ∨
      review check_9cd403870e4a_24 e = .prohibited ↔ occurred check_9cd403870e4a_24 e :=
  event_iff check_9cd403870e4a_24 e
example : tests check_9cd403870e4a_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
