import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第六条（节选）　自然资源和规划主管部门负责本辖区历史城区、历史文化街区、历史地段、历史建筑、传统风貌建筑保护的监督管理。
直接负责事项
-/
def check_25ca18dd5896_6 : Rule := ⟨.direct, "自然资源和规划主管部门", "本辖区历史城区、历史文化街区、历史地段、历史建筑、传统风貌建筑保护的监督管理"⟩
theorem rule_25ca18dd5896_6 (x : Record) :
    assess check_25ca18dd5896_6 x = .missing ↔
      x.inScope check_25ca18dd5896_6.office check_25ca18dd5896_6.matter = .yes ∧
      allocation check_25ca18dd5896_6 x = .yes ∧ x.performed check_25ca18dd5896_6.office check_25ca18dd5896_6.matter = .no :=
  missing_iff _ _
example : tests check_25ca18dd5896_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潍坊市古树后备资源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131a726b1dc7
原文节选
第五条（节选）　住房城乡建设、交通运输、水行政、农业农村、文化和旅游、审批服务、综合行政执法等部门按照各自职责做好古树后备资源保护管理工作。
职责分工事项
-/
def check_a93356ec1a65_5 : Rule := ⟨.allocated, "住房城乡建设、交通运输、水行政、农业农村、文化和旅游、审批服务、综合行政执法等部门", "做好古树后备资源保护管理工作"⟩
theorem rule_a93356ec1a65_5 (x : Record) :
    assess check_a93356ec1a65_5 x = .missing ↔
      x.inScope check_a93356ec1a65_5.office check_a93356ec1a65_5.matter = .yes ∧
      allocation check_a93356ec1a65_5 x = .yes ∧ x.performed check_a93356ec1a65_5.office check_a93356ec1a65_5.matter = .no :=
  missing_iff _ _
example : tests check_a93356ec1a65_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第五条（节选）　市城市绿化行政主管部门负责本市的城市绿化工作。
直接负责事项
-/
def check_4dd4e4997210_5 : Rule := ⟨.direct, "市城市绿化行政主管部门", "本市的城市绿化工作"⟩
theorem rule_4dd4e4997210_5 (x : Record) :
    assess check_4dd4e4997210_5 x = .missing ↔
      x.inScope check_4dd4e4997210_5.office check_4dd4e4997210_5.matter = .yes ∧
      allocation check_4dd4e4997210_5 x = .yes ∧ x.performed check_4dd4e4997210_5.office check_4dd4e4997210_5.matter = .no :=
  missing_iff _ _
example : tests check_4dd4e4997210_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文节选
第四条（节选）　市、县（市、区）人民政府其他有关部门在各自职责范围内做好大气污染防治的监督管理工作。
职责分工事项
-/
def check_141d49870ee7_4 : Rule := ⟨.allocated, "市、县（市、区）人民政府其他有关部门", "做好大气污染防治的监督管理工作"⟩
theorem rule_141d49870ee7_4 (x : Record) :
    assess check_141d49870ee7_4 x = .missing ↔
      x.inScope check_141d49870ee7_4.office check_141d49870ee7_4.matter = .yes ∧
      allocation check_141d49870ee7_4 x = .yes ∧ x.performed check_141d49870ee7_4.office check_141d49870ee7_4.matter = .no :=
  missing_iff _ _
example : tests check_141d49870ee7_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文节选
第二十条（节选）　住房城乡建设、城市管理等部门负责对拒不执行停止工地土石方作业、建筑物拆除施工等重污染天气应急措施行为的行政处罚；
直接负责事项
-/
def check_141d49870ee7_20 : Rule := ⟨.direct, "住房城乡建设、城市管理等部门", "对拒不执行停止工地土石方作业、建筑物拆除施工等重污染天气应急措施行为的行政处罚"⟩
theorem rule_141d49870ee7_20 (x : Record) :
    assess check_141d49870ee7_20 x = .missing ↔
      x.inScope check_141d49870ee7_20.office check_141d49870ee7_20.matter = .yes ∧
      allocation check_141d49870ee7_20 x = .yes ∧ x.performed check_141d49870ee7_20.office check_141d49870ee7_20.matter = .no :=
  missing_iff _ _
example : tests check_141d49870ee7_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潍坊市志愿服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e072919484aa6
原文节选
第三条（节选）　市、县（市、区）人民政府行政审批服务部门负责本行政区域内志愿服务组织登记工作。
直接负责事项
-/
def check_b454a8964a22_3 : Rule := ⟨.direct, "市、县（市、区）人民政府行政审批服务部门", "本行政区域内志愿服务组织登记工作"⟩
theorem rule_b454a8964a22_3 (x : Record) :
    assess check_b454a8964a22_3 x = .missing ↔
      x.inScope check_b454a8964a22_3.office check_b454a8964a22_3.matter = .yes ∧
      allocation check_b454a8964a22_3 x = .yes ∧ x.performed check_b454a8964a22_3.office check_b454a8964a22_3.matter = .no :=
  missing_iff _ _
example : tests check_b454a8964a22_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潍坊市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421
原文节选
第四条（节选）　市邮政管理部门负责本市行政区域内快递业监督管理工作。
直接负责事项
-/
def check_3b5399f23622_4 : Rule := ⟨.direct, "市邮政管理部门", "本市行政区域内快递业监督管理工作"⟩
theorem rule_3b5399f23622_4 (x : Record) :
    assess check_3b5399f23622_4 x = .missing ↔
      x.inScope check_3b5399f23622_4.office check_3b5399f23622_4.matter = .yes ∧
      allocation check_3b5399f23622_4 x = .yes ∧ x.performed check_3b5399f23622_4.office check_3b5399f23622_4.matter = .no :=
  missing_iff _ _
example : tests check_3b5399f23622_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第四条（节选）　市、县（市、区）精神文明建设工作机构负责本行政区域内文明行为促进工作的规划指导、组织协调、督促检查等。
直接负责事项
-/
def check_13f2540452ed_4 : Rule := ⟨.direct, "市、县（市、区）精神文明建设工作机构", "本行政区域内文明行为促进工作的规划指导、组织协调、督促检查等"⟩
theorem rule_13f2540452ed_4 (x : Record) :
    assess check_13f2540452ed_4 x = .missing ↔
      x.inScope check_13f2540452ed_4.office check_13f2540452ed_4.matter = .yes ∧
      allocation check_13f2540452ed_4 x = .yes ∧ x.performed check_13f2540452ed_4.office check_13f2540452ed_4.matter = .no :=
  missing_iff _ _
example : tests check_13f2540452ed_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第四条（节选）　市、县（市、区）人民政府文化和旅游部门负责本行政区域内文物保护的监督管理。
直接负责事项
-/
def check_5ff8c5397f83_4 : Rule := ⟨.direct, "市、县（市、区）人民政府文化和旅游部门", "本行政区域内文物保护的监督管理"⟩
theorem rule_5ff8c5397f83_4 (x : Record) :
    assess check_5ff8c5397f83_4 x = .missing ↔
      x.inScope check_5ff8c5397f83_4.office check_5ff8c5397f83_4.matter = .yes ∧
      allocation check_5ff8c5397f83_4 x = .yes ∧ x.performed check_5ff8c5397f83_4.office check_5ff8c5397f83_4.matter = .no :=
  missing_iff _ _
example : tests check_5ff8c5397f83_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第三十八条（节选）　生态环境、城市管理等有关部门在各自职责范围内加强海洋垃圾污染防治的监督指导和保障。
职责分工事项
-/
def check_52b38420a9d9_38 : Rule := ⟨.allocated, "生态环境、城市管理等有关部门", "加强海洋垃圾污染防治的监督指导和保障"⟩
theorem rule_52b38420a9d9_38 (x : Record) :
    assess check_52b38420a9d9_38 x = .missing ↔
      x.inScope check_52b38420a9d9_38.office check_52b38420a9d9_38.matter = .yes ∧
      allocation check_52b38420a9d9_38 x = .yes ∧ x.performed check_52b38420a9d9_38.office check_52b38420a9d9_38.matter = .no :=
  missing_iff _ _
example : tests check_52b38420a9d9_38 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第五条（节选）　市人民政府海洋发展和渔业行政主管部门负责全市海洋牧场建设、经营活动的监督管理。
直接负责事项
-/
def check_ffb29b320ede_5 : Rule := ⟨.direct, "市人民政府海洋发展和渔业行政主管部门", "全市海洋牧场建设、经营活动的监督管理"⟩
theorem rule_ffb29b320ede_5 (x : Record) :
    assess check_ffb29b320ede_5 x = .missing ↔
      x.inScope check_ffb29b320ede_5.office check_ffb29b320ede_5.matter = .yes ∧
      allocation check_ffb29b320ede_5 x = .yes ∧ x.performed check_ffb29b320ede_5.office check_ffb29b320ede_5.matter = .no :=
  missing_iff _ _
example : tests check_ffb29b320ede_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第五条（节选）　住房城乡建设主管部门负责海绵城市建设的统筹协调、技术指导、监督管理等工作。
直接负责事项
-/
def check_4d56495935c9_5 : Rule := ⟨.direct, "住房城乡建设主管部门", "海绵城市建设的统筹协调、技术指导、监督管理等工作"⟩
theorem rule_4d56495935c9_5 (x : Record) :
    assess check_4d56495935c9_5 x = .missing ↔
      x.inScope check_4d56495935c9_5.office check_4d56495935c9_5.matter = .yes ∧
      allocation check_4d56495935c9_5 x = .yes ∧ x.performed check_4d56495935c9_5.office check_4d56495935c9_5.matter = .no :=
  missing_iff _ _
example : tests check_4d56495935c9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第四条（节选）　市、县（市、区）人民政府负责本行政区域内的消防工作。
直接负责事项
-/
def check_7e65bc0b89c6_4 : Rule := ⟨.direct, "市、县（市、区）人民政府", "本行政区域内的消防工作"⟩
theorem rule_7e65bc0b89c6_4 (x : Record) :
    assess check_7e65bc0b89c6_4 x = .missing ↔
      x.inScope check_7e65bc0b89c6_4.office check_7e65bc0b89c6_4.matter = .yes ∧
      allocation check_7e65bc0b89c6_4 x = .yes ∧ x.performed check_7e65bc0b89c6_4.office check_7e65bc0b89c6_4.matter = .no :=
  missing_iff _ _
example : tests check_7e65bc0b89c6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潍坊市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707625a64a0164
原文节选
第七条（节选）　公安机关负责燃放烟花爆竹的公共安全管理。
直接负责事项
-/
def check_ae4d5ca44e71_7 : Rule := ⟨.direct, "公安机关", "燃放烟花爆竹的公共安全管理"⟩
theorem rule_ae4d5ca44e71_7 (x : Record) :
    assess check_ae4d5ca44e71_7 x = .missing ↔
      x.inScope check_ae4d5ca44e71_7.office check_ae4d5ca44e71_7.matter = .yes ∧
      allocation check_ae4d5ca44e71_7 x = .yes ∧ x.performed check_ae4d5ca44e71_7.office check_ae4d5ca44e71_7.matter = .no :=
  missing_iff _ _
example : tests check_ae4d5ca44e71_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第四条（节选）　市、县（市、区）人民政府特种设备安全监督管理部门负责对本辖区内电梯安全实施监督管理。
直接负责事项
-/
def check_fc4a37c559f5_4 : Rule := ⟨.direct, "市、县（市、区）人民政府特种设备安全监督管理部门", "对本辖区内电梯安全实施监督管理"⟩
theorem rule_fc4a37c559f5_4 (x : Record) :
    assess check_fc4a37c559f5_4 x = .missing ↔
      x.inScope check_fc4a37c559f5_4.office check_fc4a37c559f5_4.matter = .yes ∧
      allocation check_fc4a37c559f5_4 x = .yes ∧ x.performed check_fc4a37c559f5_4.office check_fc4a37c559f5_4.matter = .no :=
  missing_iff _ _
example : tests check_fc4a37c559f5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第四条（节选）　市、县（市、区）文化和旅游行政主管部门、退役军人工作主管部门在各自职责范围内负责本行政区域内红色文化资源保护工作的指导、监督和管理。
职责分工事项
-/
def check_0aed0c475d80_4 : Rule := ⟨.allocated, "市、县（市、区）文化和旅游行政主管部门、退役军人工作主管部门", "负责本行政区域内红色文化资源保护工作的指导、监督和管理"⟩
theorem rule_0aed0c475d80_4 (x : Record) :
    assess check_0aed0c475d80_4 x = .missing ↔
      x.inScope check_0aed0c475d80_4.office check_0aed0c475d80_4.matter = .yes ∧
      allocation check_0aed0c475d80_4 x = .yes ∧ x.performed check_0aed0c475d80_4.office check_0aed0c475d80_4.matter = .no :=
  missing_iff _ _
example : tests check_0aed0c475d80_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第二十三条（节选）　市、县（市、区）人民政府负责定期组织有关部门对本行政区域内不可移动红色文化资源、可移动红色文化资源收藏单位的用水、用电、用气以及防火、防盗、防雷等管理情况开展检查。
直接负责事项
-/
def check_0aed0c475d80_23 : Rule := ⟨.direct, "市、县（市、区）人民政府", "定期组织有关部门对本行政区域内不可移动红色文化资源、可移动红色文化资源收藏单位的用水、用电、用气以及防火、防盗、防雷等管理情况开展检查"⟩
theorem rule_0aed0c475d80_23 (x : Record) :
    assess check_0aed0c475d80_23 x = .missing ↔
      x.inScope check_0aed0c475d80_23.office check_0aed0c475d80_23.matter = .yes ∧
      allocation check_0aed0c475d80_23 x = .yes ∧ x.performed check_0aed0c475d80_23.office check_0aed0c475d80_23.matter = .no :=
  missing_iff _ _
example : tests check_0aed0c475d80_23 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第四条（节选）　市、县（市、区）公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_3b38080ff161_4 : Rule := ⟨.direct, "市、县（市、区）公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_3b38080ff161_4 (x : Record) :
    assess check_3b38080ff161_4 x = .missing ↔
      x.inScope check_3b38080ff161_4.office check_3b38080ff161_4.matter = .yes ∧
      allocation check_3b38080ff161_4 x = .yes ∧ x.performed check_3b38080ff161_4.office check_3b38080ff161_4.matter = .no :=
  missing_iff _ _
example : tests check_3b38080ff161_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第五条（节选）　潍坊市人民政府负责对青州古城的规划、保护、管理和利用工作进行监督和指导。
直接负责事项
-/
def check_b4d17d614b45_5 : Rule := ⟨.direct, "潍坊市人民政府", "对青州古城的规划、保护、管理和利用工作进行监督和指导"⟩
theorem rule_b4d17d614b45_5 (x : Record) :
    assess check_b4d17d614b45_5 x = .missing ↔
      x.inScope check_b4d17d614b45_5.office check_b4d17d614b45_5.matter = .yes ∧
      allocation check_b4d17d614b45_5 x = .yes ∧ x.performed check_b4d17d614b45_5.office check_b4d17d614b45_5.matter = .no :=
  missing_iff _ _
example : tests check_b4d17d614b45_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第三条（节选）　市、县（市、区）人民政府商务部门负责指导风筝文化产品交易市场的规划建设和风筝文化产品的国内外市场开拓。
直接负责事项
-/
def check_167b85096c28_3 : Rule := ⟨.direct, "市、县（市、区）人民政府商务部门", "指导风筝文化产品交易市场的规划建设和风筝文化产品的国内外市场开拓"⟩
theorem rule_167b85096c28_3 (x : Record) :
    assess check_167b85096c28_3 x = .missing ↔
      x.inScope check_167b85096c28_3.office check_167b85096c28_3.matter = .yes ∧
      allocation check_167b85096c28_3 x = .yes ∧ x.performed check_167b85096c28_3.office check_167b85096c28_3.matter = .no :=
  missing_iff _ _
example : tests check_167b85096c28_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
