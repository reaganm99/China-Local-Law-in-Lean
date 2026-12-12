import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第五条（节选）　住房城乡建设部门负责传统村落保护传承利用工作的指导和监督管理。
直接负责事项
-/
def check_820066c043cf_5 : Rule := ⟨.direct, "住房城乡建设部门", "传统村落保护传承利用工作的指导和监督管理"⟩
theorem rule_820066c043cf_5 (x : Record) :
    assess check_820066c043cf_5 x = .missing ↔
      x.inScope check_820066c043cf_5.office check_820066c043cf_5.matter = .yes ∧
      allocation check_820066c043cf_5 x = .yes ∧ x.performed check_820066c043cf_5.office check_820066c043cf_5.matter = .no :=
  missing_iff _ _
example : tests check_820066c043cf_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第五条（节选）　城市管理主管部门负责道路范围以外公共区域的停车秩序管理工作；
直接负责事项
-/
def check_b1f0c753829c_5 : Rule := ⟨.direct, "城市管理主管部门", "道路范围以外公共区域的停车秩序管理工作"⟩
theorem rule_b1f0c753829c_5 (x : Record) :
    assess check_b1f0c753829c_5 x = .missing ↔
      x.inScope check_b1f0c753829c_5.office check_b1f0c753829c_5.matter = .yes ∧
      allocation check_b1f0c753829c_5 x = .yes ∧ x.performed check_b1f0c753829c_5.office check_b1f0c753829c_5.matter = .no :=
  missing_iff _ _
example : tests check_b1f0c753829c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第五条（节选）　市政府有关部门按照各自职责，共同做好城市国际化促进工作。
职责分工事项
-/
def check_7ab13944d29f_5 : Rule := ⟨.allocated, "市政府有关部门", "共同做好城市国际化促进工作"⟩
theorem rule_7ab13944d29f_5 (x : Record) :
    assess check_7ab13944d29f_5 x = .missing ↔
      x.inScope check_7ab13944d29f_5.office check_7ab13944d29f_5.matter = .yes ∧
      allocation check_7ab13944d29f_5 x = .yes ∧ x.performed check_7ab13944d29f_5.office check_7ab13944d29f_5.matter = .no :=
  missing_iff _ _
example : tests check_7ab13944d29f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第六条（节选）　自然资源、城乡规划、生态环境、城市管理、水行政、海洋、文化和旅游、林业等部门应当按照各自职责，依法开展城市风貌保护相关工作。
职责分工事项
-/
def check_aa6d0d64f364_6 : Rule := ⟨.allocated, "自然资源、城乡规划、生态环境、城市管理、水行政、海洋、文化和旅游、林业等部门", "依法开展城市风貌保护相关工作"⟩
theorem rule_aa6d0d64f364_6 (x : Record) :
    assess check_aa6d0d64f364_6 x = .missing ↔
      x.inScope check_aa6d0d64f364_6.office check_aa6d0d64f364_6.matter = .yes ∧
      allocation check_aa6d0d64f364_6 x = .yes ∧ x.performed check_aa6d0d64f364_6.office check_aa6d0d64f364_6.matter = .no :=
  missing_iff _ _
example : tests check_aa6d0d64f364_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第五十条（节选）　市、区（县级市）民政部门负责本行政区域内的养老服务人员培训和居民的老年人护理知识培训工作。
直接负责事项
-/
def check_f9d788f9021c_50 : Rule := ⟨.direct, "市、区（县级市）民政部门", "本行政区域内的养老服务人员培训和居民的老年人护理知识培训工作"⟩
theorem rule_f9d788f9021c_50 (x : Record) :
    assess check_f9d788f9021c_50 x = .missing ↔
      x.inScope check_f9d788f9021c_50.office check_f9d788f9021c_50.matter = .yes ∧
      allocation check_f9d788f9021c_50 x = .yes ∧ x.performed check_f9d788f9021c_50.office check_f9d788f9021c_50.matter = .no :=
  missing_iff _ _
example : tests check_f9d788f9021c_50 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文节选
第五条（节选）　自然资源行政主管部门负责山体保护的监督管理工作。
直接负责事项
-/
def check_59c3e7be575d_5 : Rule := ⟨.direct, "自然资源行政主管部门", "山体保护的监督管理工作"⟩
theorem rule_59c3e7be575d_5 (x : Record) :
    assess check_59c3e7be575d_5 x = .missing ↔
      x.inScope check_59c3e7be575d_5.office check_59c3e7be575d_5.matter = .yes ∧
      allocation check_59c3e7be575d_5 x = .yes ∧ x.performed check_59c3e7be575d_5.office check_59c3e7be575d_5.matter = .no :=
  missing_iff _ _
example : tests check_59c3e7be575d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第六条（节选）　农业农村主管部门负责文登西洋参保护和发展的统筹协调、支持引导、服务保障等工作。
直接负责事项
-/
def check_f1b72052fde5_6 : Rule := ⟨.direct, "农业农村主管部门", "文登西洋参保护和发展的统筹协调、支持引导、服务保障等工作"⟩
theorem rule_f1b72052fde5_6 (x : Record) :
    assess check_f1b72052fde5_6 x = .missing ↔
      x.inScope check_f1b72052fde5_6.office check_f1b72052fde5_6.matter = .yes ∧
      allocation check_f1b72052fde5_6 x = .yes ∧ x.performed check_f1b72052fde5_6.office check_f1b72052fde5_6.matter = .no :=
  missing_iff _ _
example : tests check_f1b72052fde5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文节选
第三十条（节选）　5.海洋发展主管部门负责渔业船舶瓶装气体使用的安全监督管理；
直接负责事项
-/
def check_1dd54055c470_30 : Rule := ⟨.direct, "5.海洋发展主管部门", "渔业船舶瓶装气体使用的安全监督管理"⟩
theorem rule_1dd54055c470_30 (x : Record) :
    assess check_1dd54055c470_30 x = .missing ↔
      x.inScope check_1dd54055c470_30.office check_1dd54055c470_30.matter = .yes ∧
      allocation check_1dd54055c470_30 x = .yes ∧ x.performed check_1dd54055c470_30.office check_1dd54055c470_30.matter = .no :=
  missing_iff _ _
example : tests check_1dd54055c470_30 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第六条（节选）　海事管理机构负责海上交通安全统一监督管理工作。
直接负责事项
-/
def check_8fc48d1f0467_6 : Rule := ⟨.direct, "海事管理机构", "海上交通安全统一监督管理工作"⟩
theorem rule_8fc48d1f0467_6 (x : Record) :
    assess check_8fc48d1f0467_6 x = .missing ↔
      x.inScope check_8fc48d1f0467_6.office check_8fc48d1f0467_6.matter = .yes ∧
      allocation check_8fc48d1f0467_6 x = .yes ∧ x.performed check_8fc48d1f0467_6.office check_8fc48d1f0467_6.matter = .no :=
  missing_iff _ _
example : tests check_8fc48d1f0467_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第六条（节选）　自然资源主管部门负责海岸线向陆地一侧海岸带涉及自然资源保护的监督管理。
直接负责事项
-/
def check_329ec2c4b1d8_6 : Rule := ⟨.direct, "自然资源主管部门", "海岸线向陆地一侧海岸带涉及自然资源保护的监督管理"⟩
theorem rule_329ec2c4b1d8_6 (x : Record) :
    assess check_329ec2c4b1d8_6 x = .missing ↔
      x.inScope check_329ec2c4b1d8_6.office check_329ec2c4b1d8_6.matter = .yes ∧
      allocation check_329ec2c4b1d8_6 x = .yes ∧ x.performed check_329ec2c4b1d8_6.office check_329ec2c4b1d8_6.matter = .no :=
  missing_iff _ _
example : tests check_329ec2c4b1d8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文节选
第五条（节选）　渔业行政主管部门负责海洋牧场的综合协调和管理工作。
直接负责事项
-/
def check_d5cae19aab85_5 : Rule := ⟨.direct, "渔业行政主管部门", "海洋牧场的综合协调和管理工作"⟩
theorem rule_d5cae19aab85_5 (x : Record) :
    assess check_d5cae19aab85_5 x = .missing ↔
      x.inScope check_d5cae19aab85_5.office check_d5cae19aab85_5.matter = .yes ∧
      allocation check_d5cae19aab85_5 x = .yes ∧ x.performed check_d5cae19aab85_5.office check_d5cae19aab85_5.matter = .no :=
  missing_iff _ _
example : tests check_d5cae19aab85_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第六条（节选）　自然资源主管部门负责温泉资源勘查、开采、利用的监督管理工作。
直接负责事项
-/
def check_5aebaae81f5b_6 : Rule := ⟨.direct, "自然资源主管部门", "温泉资源勘查、开采、利用的监督管理工作"⟩
theorem rule_5aebaae81f5b_6 (x : Record) :
    assess check_5aebaae81f5b_6 x = .missing ↔
      x.inScope check_5aebaae81f5b_6.office check_5aebaae81f5b_6.matter = .yes ∧
      allocation check_5aebaae81f5b_6 x = .yes ∧ x.performed check_5aebaae81f5b_6.office check_5aebaae81f5b_6.matter = .no :=
  missing_iff _ _
example : tests check_5aebaae81f5b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《威海市生活垃圾资源化利用规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d
原文节选
第四条（节选）　市、区（县级市）人民政府环境卫生主管部门负责生活垃圾资源化利用的组织、指导和监督管理工作。
直接负责事项
-/
def check_4bcd00716b3e_4 : Rule := ⟨.direct, "市、区（县级市）人民政府环境卫生主管部门", "生活垃圾资源化利用的组织、指导和监督管理工作"⟩
theorem rule_4bcd00716b3e_4 (x : Record) :
    assess check_4bcd00716b3e_4 x = .missing ↔
      x.inScope check_4bcd00716b3e_4.office check_4bcd00716b3e_4.matter = .yes ∧
      allocation check_4bcd00716b3e_4 x = .yes ∧ x.performed check_4bcd00716b3e_4.office check_4bcd00716b3e_4.matter = .no :=
  missing_iff _ _
example : tests check_4bcd00716b3e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第五条（节选）　市、区（县级市）人民政府城市建设管理主管部门负责精致城市建设的综合协调和监督指导工作。
直接负责事项
-/
def check_a351da003a05_5 : Rule := ⟨.direct, "市、区（县级市）人民政府城市建设管理主管部门", "精致城市建设的综合协调和监督指导工作"⟩
theorem rule_a351da003a05_5 (x : Record) :
    assess check_a351da003a05_5 x = .missing ↔
      x.inScope check_a351da003a05_5.office check_a351da003a05_5.matter = .yes ∧
      allocation check_a351da003a05_5 x = .yes ∧ x.performed check_a351da003a05_5.office check_a351da003a05_5.matter = .no :=
  missing_iff _ _
example : tests check_a351da003a05_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第五条（节选）　市、区（县级市）水行政主管部门负责本行政区域内节水工作。
直接负责事项
-/
def check_96c2df1d4fe3_5 : Rule := ⟨.direct, "市、区（县级市）水行政主管部门", "本行政区域内节水工作"⟩
theorem rule_96c2df1d4fe3_5 (x : Record) :
    assess check_96c2df1d4fe3_5 x = .missing ↔
      x.inScope check_96c2df1d4fe3_5.office check_96c2df1d4fe3_5.matter = .yes ∧
      allocation check_96c2df1d4fe3_5 x = .yes ∧ x.performed check_96c2df1d4fe3_5.office check_96c2df1d4fe3_5.matter = .no :=
  missing_iff _ _
example : tests check_96c2df1d4fe3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第六条（节选）　市生态环境主管部门负责本行政区域水功能区划的编制和饮用水水源地污染防治的统一监督管理。
直接负责事项
-/
def check_ccbaa8488601_6 : Rule := ⟨.direct, "市生态环境主管部门", "本行政区域水功能区划的编制和饮用水水源地污染防治的统一监督管理"⟩
theorem rule_ccbaa8488601_6 (x : Record) :
    assess check_ccbaa8488601_6 x = .missing ↔
      x.inScope check_ccbaa8488601_6.office check_ccbaa8488601_6.matter = .yes ∧
      allocation check_ccbaa8488601_6 x = .yes ∧ x.performed check_ccbaa8488601_6.office check_ccbaa8488601_6.matter = .no :=
  missing_iff _ _
example : tests check_ccbaa8488601_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
