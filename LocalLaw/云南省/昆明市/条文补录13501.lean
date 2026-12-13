import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第二条（节选）　市人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法和法律规定行使职权。
转引依据与办理记录
-/
def check_2a43a59234a9_2 : Rule :=
  ⟨"市人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，", "宪法和法律规定", "行使职权", .direct⟩
theorem rule_2a43a59234a9_2 (e : Evidence) :
    documented check_2a43a59234a9_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_2a43a59234a9_2.matter = .yes ∧
      e.identified check_2a43a59234a9_2.basis = .yes ∧ e.fits check_2a43a59234a9_2.matter check_2a43a59234a9_2.basis = .yes ∧
      condition check_2a43a59234a9_2.mode e = true ∧ e.performed check_2a43a59234a9_2.basis check_2a43a59234a9_2.action = .yes :=
  documented_iff check_2a43a59234a9_2 e
example : tests check_2a43a59234a9_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第七条（节选）　经市人民政府确定的城市轨道交通建设经营单位负责本市城市轨道交通的投资、建设、运营和管理，并依照本条例对扰乱和损害城市轨道交通范围内公共场所的运营秩序、环境卫生的行为实施监督管理。
转引依据与办理记录
-/
def check_9fe057337e06_7 : Rule :=
  ⟨"经市人民政府确定的城市轨道交通建设经营单位负责本市城市轨道交通的投资、建设、运营和管理，并", "本条例", "对扰乱和损害城市轨道交通范围内公共场所的运营秩序、环境卫生的行为实施监督管理", .direct⟩
theorem rule_9fe057337e06_7 (e : Evidence) :
    documented check_9fe057337e06_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_9fe057337e06_7.matter = .yes ∧
      e.identified check_9fe057337e06_7.basis = .yes ∧ e.fits check_9fe057337e06_7.matter check_9fe057337e06_7.basis = .yes ∧
      condition check_9fe057337e06_7.mode e = true ∧ e.performed check_9fe057337e06_7.basis check_9fe057337e06_7.action = .yes :=
  documented_iff check_9fe057337e06_7 e
example : tests check_9fe057337e06_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《昆明滇池国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873
原文节选
第二十三条（节选）　经云南省人民政府、昆明市人民政府批准纳入度假区规划控制的区域，参照本条例执行。
参照依据与可比性记录
-/
def check_673143c14a88_23 : Rule :=
  ⟨"经云南省人民政府、昆明市人民政府批准纳入度假区规划控制的区域，", "本条例", "执行", .reference⟩
theorem rule_673143c14a88_23 (e : Evidence) :
    documented check_673143c14a88_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_673143c14a88_23.matter = .yes ∧
      e.identified check_673143c14a88_23.basis = .yes ∧ e.fits check_673143c14a88_23.matter check_673143c14a88_23.basis = .yes ∧
      condition check_673143c14a88_23.mode e = true ∧ e.performed check_673143c14a88_23.basis check_673143c14a88_23.action = .yes :=
  documented_iff check_673143c14a88_23 e
example : tests check_673143c14a88_23 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第二十八条（节选）　经国务院、省人民政府批准在经开区管辖范围内设立的特殊功能区域和经省、市人民政府批准纳入经开区规划控制的其他区域内的组织和个人参照本条例执行。
参照依据与可比性记录
-/
def check_757eb7f43d28_28 : Rule :=
  ⟨"经国务院、省人民政府批准在经开区管辖范围内设立的特殊功能区域和经省、市人民政府批准纳入经开区规划控制的其他区域内的组织和个人", "本条例", "执行", .reference⟩
theorem rule_757eb7f43d28_28 (e : Evidence) :
    documented check_757eb7f43d28_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_757eb7f43d28_28.matter = .yes ∧
      e.identified check_757eb7f43d28_28.basis = .yes ∧ e.fits check_757eb7f43d28_28.matter check_757eb7f43d28_28.basis = .yes ∧
      condition check_757eb7f43d28_28.mode e = true ∧ e.performed check_757eb7f43d28_28.basis check_757eb7f43d28_28.action = .yes :=
  documented_iff check_757eb7f43d28_28 e
example : tests check_757eb7f43d28_28 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第三十二条（节选）　经国务院、省人民政府批准在高新区管辖范围内设立的特殊功能区域和经省、市人民政府批准纳入高新区规划控制的其他区域内的组织和个人参照本条例执行。
参照依据与可比性记录
-/
def check_6603e1f86389_32 : Rule :=
  ⟨"经国务院、省人民政府批准在高新区管辖范围内设立的特殊功能区域和经省、市人民政府批准纳入高新区规划控制的其他区域内的组织和个人", "本条例", "执行", .reference⟩
theorem rule_6603e1f86389_32 (e : Evidence) :
    documented check_6603e1f86389_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_6603e1f86389_32.matter = .yes ∧
      e.identified check_6603e1f86389_32.basis = .yes ∧ e.fits check_6603e1f86389_32.matter check_6603e1f86389_32.basis = .yes ∧
      condition check_6603e1f86389_32.mode e = true ∧ e.performed check_6603e1f86389_32.basis check_6603e1f86389_32.action = .yes :=
  documented_iff check_6603e1f86389_32 e
example : tests check_6603e1f86389_32 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
