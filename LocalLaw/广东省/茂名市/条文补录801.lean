import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第五条（节选）　市场监督管理主管部门负责规范和维护化橘红市场秩序、知识产权保护等工作。
直接负责事项
-/
def check_b07f33457eb2_5 : Rule := ⟨.direct, "市场监督管理主管部门", "规范和维护化橘红市场秩序、知识产权保护等工作"⟩
theorem rule_b07f33457eb2_5 (x : Record) :
    assess check_b07f33457eb2_5 x = .missing ↔
      x.inScope check_b07f33457eb2_5.office check_b07f33457eb2_5.matter = .yes ∧
      allocation check_b07f33457eb2_5 x = .yes ∧ x.performed check_b07f33457eb2_5.office check_b07f33457eb2_5.matter = .no :=
  missing_iff _ _
example : tests check_b07f33457eb2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文节选
第五条（节选）　交通运输主管部门负责组织实施危险化学品道路运输管理工作。
直接负责事项
-/
def check_b4388f7cdf3e_5 : Rule := ⟨.direct, "交通运输主管部门", "组织实施危险化学品道路运输管理工作"⟩
theorem rule_b4388f7cdf3e_5 (x : Record) :
    assess check_b4388f7cdf3e_5 x = .missing ↔
      x.inScope check_b4388f7cdf3e_5.office check_b4388f7cdf3e_5.matter = .yes ∧
      allocation check_b4388f7cdf3e_5 x = .yes ∧ x.performed check_b4388f7cdf3e_5.office check_b4388f7cdf3e_5.matter = .no :=
  missing_iff _ _
example : tests check_b4388f7cdf3e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文节选
第七条（节选）　市人民政府负责危险化学品道路运输监管信息系统的建设、管理和维护工作。
直接负责事项
-/
def check_b4388f7cdf3e_7 : Rule := ⟨.direct, "市人民政府", "危险化学品道路运输监管信息系统的建设、管理和维护工作"⟩
theorem rule_b4388f7cdf3e_7 (x : Record) :
    assess check_b4388f7cdf3e_7 x = .missing ↔
      x.inScope check_b4388f7cdf3e_7.office check_b4388f7cdf3e_7.matter = .yes ∧
      allocation check_b4388f7cdf3e_7 x = .yes ∧ x.performed check_b4388f7cdf3e_7.office check_b4388f7cdf3e_7.matter = .no :=
  missing_iff _ _
example : tests check_b4388f7cdf3e_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第五条（节选）　区（县级市）市容和环境卫生主管部门负责本辖区内的市容和环境卫生管理工作。
直接负责事项
-/
def check_7b314c82ae9d_5 : Rule := ⟨.direct, "区（县级市）市容和环境卫生主管部门", "本辖区内的市容和环境卫生管理工作"⟩
theorem rule_7b314c82ae9d_5 (x : Record) :
    assess check_7b314c82ae9d_5 x = .missing ↔
      x.inScope check_7b314c82ae9d_5.office check_7b314c82ae9d_5.matter = .yes ∧
      allocation check_7b314c82ae9d_5 x = .yes ∧ x.performed check_7b314c82ae9d_5.office check_7b314c82ae9d_5.matter = .no :=
  missing_iff _ _
example : tests check_7b314c82ae9d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文节选
第四条（节选）　市、区（县级市）精神文明建设委员会办事机构负责本行政区域内文明行为促进工作的组织协调、督促检查等工作。
直接负责事项
-/
def check_210403cce665_4 : Rule := ⟨.direct, "市、区（县级市）精神文明建设委员会办事机构", "本行政区域内文明行为促进工作的组织协调、督促检查等工作"⟩
theorem rule_210403cce665_4 (x : Record) :
    assess check_210403cce665_4 x = .missing ↔
      x.inScope check_210403cce665_4.office check_210403cce665_4.matter = .yes ∧
      allocation check_210403cce665_4 x = .yes ∧ x.performed check_210403cce665_4.office check_210403cce665_4.matter = .no :=
  missing_iff _ _
example : tests check_210403cce665_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《茂名市新业态经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606
原文节选
第五条（节选）　行业主管部门负责指导和监督本行业、本系统新业态经营场所的消防安全工作。
直接负责事项
-/
def check_070dc95d1ae0_5 : Rule := ⟨.direct, "行业主管部门", "指导和监督本行业、本系统新业态经营场所的消防安全工作"⟩
theorem rule_070dc95d1ae0_5 (x : Record) :
    assess check_070dc95d1ae0_5 x = .missing ↔
      x.inScope check_070dc95d1ae0_5.office check_070dc95d1ae0_5.matter = .yes ∧
      allocation check_070dc95d1ae0_5 x = .yes ∧ x.performed check_070dc95d1ae0_5.office check_070dc95d1ae0_5.matter = .no :=
  missing_iff _ _
example : tests check_070dc95d1ae0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第五条（节选）　农业农村主管部门负责本行政区域内农村宅基地改革和管理有关工作。
直接负责事项
-/
def check_666a5303770d_5 : Rule := ⟨.direct, "农业农村主管部门", "本行政区域内农村宅基地改革和管理有关工作"⟩
theorem rule_666a5303770d_5 (x : Record) :
    assess check_666a5303770d_5 x = .missing ↔
      x.inScope check_666a5303770d_5.office check_666a5303770d_5.matter = .yes ∧
      allocation check_666a5303770d_5 x = .yes ∧ x.performed check_666a5303770d_5.office check_666a5303770d_5.matter = .no :=
  missing_iff _ _
example : tests check_666a5303770d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《茂名市森林防火联防条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42
原文节选
第五条（节选）　市、区（县级市）林业主管部门负责组织实施森林防火联防的具体工作。
直接负责事项
-/
def check_5b644322a57e_5 : Rule := ⟨.direct, "市、区（县级市）林业主管部门", "组织实施森林防火联防的具体工作"⟩
theorem rule_5b644322a57e_5 (x : Record) :
    assess check_5b644322a57e_5 x = .missing ↔
      x.inScope check_5b644322a57e_5.office check_5b644322a57e_5.matter = .yes ∧
      allocation check_5b644322a57e_5 x = .yes ∧ x.performed check_5b644322a57e_5.office check_5b644322a57e_5.matter = .no :=
  missing_iff _ _
example : tests check_5b644322a57e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第五条（节选）　市、区（县级市）气象主管机构负责灾害性天气的监测、预报、预警以及气候可行性论证、气象灾害风险评估、人工影响天气、雷电防护等气象灾害防御的管理、服务和监督工作。
直接负责事项
-/
def check_ed55f0012df8_5 : Rule := ⟨.direct, "市、区（县级市）气象主管机构", "灾害性天气的监测、预报、预警以及气候可行性论证、气象灾害风险评估、人工影响天气、雷电防护等气象灾害防御的管理、服务和监督工作"⟩
theorem rule_ed55f0012df8_5 (x : Record) :
    assess check_ed55f0012df8_5 x = .missing ↔
      x.inScope check_ed55f0012df8_5.office check_ed55f0012df8_5.matter = .yes ∧
      allocation check_ed55f0012df8_5 x = .yes ∧ x.performed check_ed55f0012df8_5.office check_ed55f0012df8_5.matter = .no :=
  missing_iff _ _
example : tests check_ed55f0012df8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第四条（节选）　城市管理和综合执法部门负责城市建成区和其他实行城市化管理区域的生活垃圾分类管理工作。
直接负责事项
-/
def check_c7d9b1925f80_4 : Rule := ⟨.direct, "城市管理和综合执法部门", "城市建成区和其他实行城市化管理区域的生活垃圾分类管理工作"⟩
theorem rule_c7d9b1925f80_4 (x : Record) :
    assess check_c7d9b1925f80_4 x = .missing ↔
      x.inScope check_c7d9b1925f80_4.office check_c7d9b1925f80_4.matter = .yes ∧
      allocation check_c7d9b1925f80_4 x = .yes ∧ x.performed check_c7d9b1925f80_4.office check_c7d9b1925f80_4.matter = .no :=
  missing_iff _ _
example : tests check_c7d9b1925f80_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第五条（节选）　生态环境主管部门负责本行政区域内畜禽养殖污染防治的统一监督管理。
直接负责事项
-/
def check_4f70fd66c3ac_5 : Rule := ⟨.direct, "生态环境主管部门", "本行政区域内畜禽养殖污染防治的统一监督管理"⟩
theorem rule_4f70fd66c3ac_5 (x : Record) :
    assess check_4f70fd66c3ac_5 x = .missing ↔
      x.inScope check_4f70fd66c3ac_5.office check_4f70fd66c3ac_5.matter = .yes ∧
      allocation check_4f70fd66c3ac_5 x = .yes ∧ x.performed check_4f70fd66c3ac_5.office check_4f70fd66c3ac_5.matter = .no :=
  missing_iff _ _
example : tests check_4f70fd66c3ac_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第五条（节选）　生态环境主管部门负责高州水库水质污染防治的统一监督管理和指导农村生活污水处理设施建设工作。
直接负责事项
-/
def check_a7ad57ee3bcb_5 : Rule := ⟨.direct, "生态环境主管部门", "高州水库水质污染防治的统一监督管理和指导农村生活污水处理设施建设工作"⟩
theorem rule_a7ad57ee3bcb_5 (x : Record) :
    assess check_a7ad57ee3bcb_5 x = .missing ↔
      x.inScope check_a7ad57ee3bcb_5.office check_a7ad57ee3bcb_5.matter = .yes ∧
      allocation check_a7ad57ee3bcb_5 x = .yes ∧ x.performed check_a7ad57ee3bcb_5.office check_a7ad57ee3bcb_5.matter = .no :=
  missing_iff _ _
example : tests check_a7ad57ee3bcb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第六条（节选）　高州水库管理机构负责对其管理范围内的水库水质进行保护和管理。
直接负责事项
-/
def check_a7ad57ee3bcb_6 : Rule := ⟨.direct, "高州水库管理机构", "对其管理范围内的水库水质进行保护和管理"⟩
theorem rule_a7ad57ee3bcb_6 (x : Record) :
    assess check_a7ad57ee3bcb_6 x = .missing ↔
      x.inScope check_a7ad57ee3bcb_6.office check_a7ad57ee3bcb_6.matter = .yes ∧
      allocation check_a7ad57ee3bcb_6 x = .yes ∧ x.performed check_a7ad57ee3bcb_6.office check_a7ad57ee3bcb_6.matter = .no :=
  missing_iff _ _
example : tests check_a7ad57ee3bcb_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第二十八条（节选）　高州水库管理机构负责对其管理范围内的水库水质进行日常巡查管理。
直接负责事项
-/
def check_a7ad57ee3bcb_28 : Rule := ⟨.direct, "高州水库管理机构", "对其管理范围内的水库水质进行日常巡查管理"⟩
theorem rule_a7ad57ee3bcb_28 (x : Record) :
    assess check_a7ad57ee3bcb_28 x = .missing ↔
      x.inScope check_a7ad57ee3bcb_28.office check_a7ad57ee3bcb_28.matter = .yes ∧
      allocation check_a7ad57ee3bcb_28 x = .yes ∧ x.performed check_a7ad57ee3bcb_28.office check_a7ad57ee3bcb_28.matter = .no :=
  missing_iff _ _
example : tests check_a7ad57ee3bcb_28 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
