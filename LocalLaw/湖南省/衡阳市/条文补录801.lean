import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《衡阳市三江六岸滨水区域规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172b6ee853b010b
原文节选
第四条（节选）　市人民政府自然资源和规划部门负责滨水区域总体规划的制定、修改、实施和监督管理工作。
直接负责事项
-/
def check_0208da6facf8_4 : Rule := ⟨.direct, "市人民政府自然资源和规划部门", "滨水区域总体规划的制定、修改、实施和监督管理工作"⟩
theorem rule_0208da6facf8_4 (x : Record) :
    assess check_0208da6facf8_4 x = .missing ↔
      x.inScope check_0208da6facf8_4.office check_0208da6facf8_4.matter = .yes ∧
      allocation check_0208da6facf8_4 x = .yes ∧ x.performed check_0208da6facf8_4.office check_0208da6facf8_4.matter = .no :=
  missing_iff _ _
example : tests check_0208da6facf8_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文节选
第五条（节选）　市人民政府生态环境主管部门负责秸秆露天禁烧的监督管理工作。
直接负责事项
-/
def check_d9b303518fd9_5 : Rule := ⟨.direct, "市人民政府生态环境主管部门", "秸秆露天禁烧的监督管理工作"⟩
theorem rule_d9b303518fd9_5 (x : Record) :
    assess check_d9b303518fd9_5 x = .missing ↔
      x.inScope check_d9b303518fd9_5.office check_d9b303518fd9_5.matter = .yes ∧
      allocation check_d9b303518fd9_5 x = .yes ∧ x.performed check_d9b303518fd9_5.office check_d9b303518fd9_5.matter = .no :=
  missing_iff _ _
example : tests check_d9b303518fd9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文节选
第五条（节选）　市、县（市、区）人民政府自然资源主管部门负责农村村民住房建设的规划、农用地转用、不动产权属登记等监督管理服务工作。
直接负责事项
-/
def check_200235256754_5 : Rule := ⟨.direct, "市、县（市、区）人民政府自然资源主管部门", "农村村民住房建设的规划、农用地转用、不动产权属登记等监督管理服务工作"⟩
theorem rule_200235256754_5 (x : Record) :
    assess check_200235256754_5 x = .missing ↔
      x.inScope check_200235256754_5.office check_200235256754_5.matter = .yes ∧
      allocation check_200235256754_5 x = .yes ∧ x.performed check_200235256754_5.office check_200235256754_5.matter = .no :=
  missing_iff _ _
example : tests check_200235256754_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文节选
第四条（节选）　市、县（市、区）人民政府自然资源主管部门负责历史文化名城、历史地段、历史文化街区、历史文化名镇、历史文化名村、传统村落保护的规划管理工作。
直接负责事项
-/
def check_691de0cbc7a1_4 : Rule := ⟨.direct, "市、县（市、区）人民政府自然资源主管部门", "历史文化名城、历史地段、历史文化街区、历史文化名镇、历史文化名村、传统村落保护的规划管理工作"⟩
theorem rule_691de0cbc7a1_4 (x : Record) :
    assess check_691de0cbc7a1_4 x = .missing ↔
      x.inScope check_691de0cbc7a1_4.office check_691de0cbc7a1_4.matter = .yes ∧
      allocation check_691de0cbc7a1_4 x = .yes ∧ x.performed check_691de0cbc7a1_4.office check_691de0cbc7a1_4.matter = .no :=
  missing_iff _ _
example : tests check_691de0cbc7a1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第二十二条（节选）　市、县（市）、南岳区城市管理部门负责大型户外广告设施设置的审批和管理。
直接负责事项
-/
def check_756c57fa6d76_22 : Rule := ⟨.direct, "市、县（市）、南岳区城市管理部门", "大型户外广告设施设置的审批和管理"⟩
theorem rule_756c57fa6d76_22 (x : Record) :
    assess check_756c57fa6d76_22 x = .missing ↔
      x.inScope check_756c57fa6d76_22.office check_756c57fa6d76_22.matter = .yes ∧
      allocation check_756c57fa6d76_22 x = .yes ∧ x.performed check_756c57fa6d76_22.office check_756c57fa6d76_22.matter = .no :=
  missing_iff _ _
example : tests check_756c57fa6d76_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第五条（节选）　市、县（市、区）人民政府公安机关交通管理部门负责机动车道、非机动车道的停车管理。
直接负责事项
-/
def check_6354d1eb0403_5 : Rule := ⟨.direct, "市、县（市、区）人民政府公安机关交通管理部门", "机动车道、非机动车道的停车管理"⟩
theorem rule_6354d1eb0403_5 (x : Record) :
    assess check_6354d1eb0403_5 x = .missing ↔
      x.inScope check_6354d1eb0403_5.office check_6354d1eb0403_5.matter = .yes ∧
      allocation check_6354d1eb0403_5 x = .yes ∧ x.performed check_6354d1eb0403_5.office check_6354d1eb0403_5.matter = .no :=
  missing_iff _ _
example : tests check_6354d1eb0403_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
