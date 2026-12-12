import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《衡阳市三江六岸滨水区域规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172b6ee853b010b
原文节选
第十条（节选）　市、区人民政府应当组织相关部门，根据滨水区域总体规划，完善滨水区域防洪、绿化、市政、饮用水水源保护等基础设施建设。
层级履行核对
-/
def check_0208da6facf8_10 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "组织相关部门，根据滨水区域总体规划，完善滨水区域防洪、绿化、市政、饮用水水源保护等基础设施建设"⟩
theorem rule_0208da6facf8_10 (e : Evidence) :
    review check_0208da6facf8_10 e = .differentLevel ↔
    (e check_0208da6facf8_10).area = .yes ∧ ∃ k, (e check_0208da6facf8_10).category = some k ∧
      k ∉ check_0208da6facf8_10.named := other_level_iff check_0208da6facf8_10 e
example : tests check_0208da6facf8_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当对秸秆露天禁烧和综合利用工作成绩显著的单位或者个人给予表彰、奖励。
层级履行核对
-/
def check_d9b303518fd9_22 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对秸秆露天禁烧和综合利用工作成绩显著的单位或者个人给予表彰、奖励"⟩
theorem rule_d9b303518fd9_22 (e : Evidence) :
    review check_d9b303518fd9_22 e = .differentLevel ↔
    (e check_d9b303518fd9_22).area = .yes ∧ ∃ k, (e check_d9b303518fd9_22).category = some k ∧
      k ∉ check_d9b303518fd9_22.named := other_level_iff check_d9b303518fd9_22 e
example : tests check_d9b303518fd9_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文节选
第四条（节选）　市、县（市、区）人民政府负责组织领导本行政区域内农村村民住房建设管理工作，对农村村民住房建设管理的机构设置、人员配备予以保障，将村庄规划和农村住房设计通用示范图集编制、执法管理等经费纳入本级财政预算。
层级职责核对
-/
def check_200235256754_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "组织领导本行政区域内农村村民住房建设管理工作，对农村村民住房建设管理的机构设置、人员配备予以保障，将村庄规划和农村住房设计通用示范图集编制、执法管理等经费纳入本级财政预算"⟩
theorem rule_200235256754_4 (e : Evidence) :
    review check_200235256754_4 e = .differentLevel ↔
    (e check_200235256754_4).area = .yes ∧ ∃ k, (e check_200235256754_4).category = some k ∧
      k ∉ check_200235256754_4.named := other_level_iff check_200235256754_4 e
example : tests check_200235256754_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文节选
第十三条（节选）　县（市、区）人民政府住房和城乡建设主管部门应当按照有关标准和技术规范要求，根据农村村民不同的建房需求，做好农村住房设计通用示范图集的编制、更新和推广工作，并免费提供给农村村民自主选择使用。
层级履行核对
-/
def check_200235256754_13 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "住房和城乡建设主管部门"), false, .duty, "按照有关标准和技术规范要求，根据农村村民不同的建房需求，做好农村住房设计通用示范图集的编制、更新和推广工作，并免费提供给农村村民自主选择使用"⟩
theorem rule_200235256754_13 (e : Evidence) :
    review check_200235256754_13 e = .differentLevel ↔
    (e check_200235256754_13).area = .yes ∧ ∃ k, (e check_200235256754_13).category = some k ∧
      k ∉ check_200235256754_13.named := other_level_iff check_200235256754_13 e
example : tests check_200235256754_13 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文节选
第三条（节选）　市、县（市、区）人民政府负责本行政区域内历史文化名城保护和监督管理工作，建立健全历史文化名城保护工作协调机制，研究处理与历史文化名城保护有关的重要事项。
层级职责核对
-/
def check_691de0cbc7a1_3 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内历史文化名城保护和监督管理工作，建立健全历史文化名城保护工作协调机制，研究处理与历史文化名城保护有关的重要事项"⟩
theorem rule_691de0cbc7a1_3 (e : Evidence) :
    review check_691de0cbc7a1_3 e = .differentLevel ↔
    (e check_691de0cbc7a1_3).area = .yes ∧ ∃ k, (e check_691de0cbc7a1_3).category = some k ∧
      k ∉ check_691de0cbc7a1_3.named := other_level_iff check_691de0cbc7a1_3 e
example : tests check_691de0cbc7a1_3 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当建立市容环境卫生管理诚信档案制度，将多次违反市容环境卫生管理规定或者情节严重的单位和个人依法向社会公开。
层级履行核对
-/
def check_756c57fa6d76_35 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立市容环境卫生管理诚信档案制度，将多次违反市容环境卫生管理规定或者情节严重的单位和个人依法向社会公开"⟩
theorem rule_756c57fa6d76_35 (e : Evidence) :
    review check_756c57fa6d76_35 e = .differentLevel ↔
    (e check_756c57fa6d76_35).area = .yes ∧ ∃ k, (e check_756c57fa6d76_35).category = some k ∧
      k ∉ check_756c57fa6d76_35.named := other_level_iff check_756c57fa6d76_35 e
example : tests check_756c57fa6d76_35 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《衡阳市平安村社区建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df2dd5e2f3fee
原文节选
第五条（节选）　市、县（市、区）人民政府应当建立平安村、社区建设智能化信息共享机制，推进公共视频监控和结构化数据等科技信息资源接入统一的大数据平台，实现公共安全监控系统联网运行。
层级履行核对
-/
def check_59f11169e48f_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立平安村、社区建设智能化信息共享机制，推进公共视频监控和结构化数据等科技信息资源接入统一的大数据平台，实现公共安全监控系统联网运行"⟩
theorem rule_59f11169e48f_5 (e : Evidence) :
    review check_59f11169e48f_5 e = .differentLevel ↔
    (e check_59f11169e48f_5).area = .yes ∧ ∃ k, (e check_59f11169e48f_5).category = some k ∧
      k ∉ check_59f11169e48f_5.named := other_level_iff check_59f11169e48f_5 e
example : tests check_59f11169e48f_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当整合扬尘污染防治工作监督管理信息，实现生态环境主管部门和有关行政主管部门扬尘污染信息共享。
层级履行核对
-/
def check_0fa6217eeb6c_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "整合扬尘污染防治工作监督管理信息，实现生态环境主管部门和有关行政主管部门扬尘污染信息共享"⟩
theorem rule_0fa6217eeb6c_21 (e : Evidence) :
    review check_0fa6217eeb6c_21 e = .differentLevel ↔
    (e check_0fa6217eeb6c_21).area = .yes ∧ ∃ k, (e check_0fa6217eeb6c_21).category = some k ∧
      k ∉ check_0fa6217eeb6c_21.named := other_level_iff check_0fa6217eeb6c_21 e
example : tests check_0fa6217eeb6c_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第四条（节选）　市、县（市、区）人民政府负责领导本行政区域机动车停车管理工作，完善停车管理机制，部署停车设施建设，加强停车分类指导，提升停车管理智能化水平。
层级职责核对
-/
def check_6354d1eb0403_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "领导本行政区域机动车停车管理工作，完善停车管理机制，部署停车设施建设，加强停车分类指导，提升停车管理智能化水平"⟩
theorem rule_6354d1eb0403_4 (e : Evidence) :
    review check_6354d1eb0403_4 e = .differentLevel ↔
    (e check_6354d1eb0403_4).area = .yes ∧ ∃ k, (e check_6354d1eb0403_4).category = some k ∧
      k ∉ check_6354d1eb0403_4.named := other_level_iff check_6354d1eb0403_4 e
example : tests check_6354d1eb0403_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
原文节选
第三条（节选）　市、县（市、区）人民政府应当将爱国卫生工作纳入国民经济和社会发展规划,将爱国卫生工作经费列入同级财政预算。
层级履行核对
-/
def check_5f325bef89f7_3 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将爱国卫生工作纳入国民经济和社会发展规划,将爱国卫生工作经费列入同级财政预算"⟩
theorem rule_5f325bef89f7_3 (e : Evidence) :
    review check_5f325bef89f7_3 e = .differentLevel ↔
    (e check_5f325bef89f7_3).area = .yes ∧ ∃ k, (e check_5f325bef89f7_3).category = some k ∧
      k ∉ check_5f325bef89f7_3.named := other_level_iff check_5f325bef89f7_3 e
example : tests check_5f325bef89f7_3 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
