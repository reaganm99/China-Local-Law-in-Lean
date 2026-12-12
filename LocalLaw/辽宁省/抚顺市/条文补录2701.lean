import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第二十三条（节选）　在居民住宅区内道路、广场、空地等场所，从事装卸货物、垃圾收运等行为的，应当采取有效措施，防止噪声污染。
明示途径核对
-/
def check_eddb072bf372_23 : Rule := ⟨"在居民住宅区内道路、广场、空地等场所，从事装卸货物、垃圾收运等行为的，", .means, "采取", "有效措施", "防止噪声污染"⟩
theorem rule_eddb072bf372_23 (e : Evidence) :
    review check_eddb072bf372_23 e = .met ↔ fulfilled check_eddb072bf372_23 e :=
  met_iff check_eddb072bf372_23 e
example : tests check_eddb072bf372_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文节选
第六条（节选）　地方铁路建设用地应当依照批准的范围和用途使用，
遵照依据核对
-/
def check_970e82d344b8_6 : Rule := ⟨"地方铁路建设用地", .source, "依照", "批准的范围和用途", "使用"⟩
theorem rule_970e82d344b8_6 (e : Evidence) :
    review check_970e82d344b8_6 e = .met ↔ fulfilled check_970e82d344b8_6 e :=
  met_iff check_970e82d344b8_6 e
example : tests check_970e82d344b8_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第八条（节选）　市发展和改革、规划、国土等行政主管部门应当按照城市供水专项规划，预留水厂、管网等供水设施建设用地。
遵照依据核对
-/
def check_80292d0d0b18_8 : Rule := ⟨"市发展和改革、规划、国土等行政主管部门", .source, "按照", "城市供水专项规划", "预留水厂、管网等供水设施建设用地"⟩
theorem rule_80292d0d0b18_8 (e : Evidence) :
    review check_80292d0d0b18_8 e = .met ↔ fulfilled check_80292d0d0b18_8 e :=
  met_iff check_80292d0d0b18_8 e
example : tests check_80292d0d0b18_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第十三条（节选）　供热设施系统维修、养护的责任单位应当按照行业技术规范标准，每年在停热期内，
遵照依据核对
-/
def check_8169b94bbb00_13 : Rule := ⟨"供热设施系统维修、养护的责任单位", .source, "按照", "行业技术规范标准", "每年在停热期内"⟩
theorem rule_8169b94bbb00_13 (e : Evidence) :
    review check_8169b94bbb00_13 e = .met ↔ fulfilled check_8169b94bbb00_13 e :=
  met_iff check_8169b94bbb00_13 e
example : tests check_8169b94bbb00_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文节选
第十二条（节选）　城市公共汽车线路的设置、调整应当根据城市发展需要及道路交通情况进行，
遵照依据核对
-/
def check_3b5b6e0a5ba0_12 : Rule := ⟨"城市公共汽车线路的设置、调整", .source, "根据", "城市发展需要及道路交通情况", "进行"⟩
theorem rule_3b5b6e0a5ba0_12 (e : Evidence) :
    review check_3b5b6e0a5ba0_12 e = .met ↔ fulfilled check_3b5b6e0a5ba0_12 e :=
  met_iff check_3b5b6e0a5ba0_12 e
example : tests check_3b5b6e0a5ba0_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第四条（节选）　市、县城市道路管理行政部门应当根据城市道路的类别，定期公布市、区和县所管辖的城市道路范围。
遵照依据核对
-/
def check_2a502540e6cd_4 : Rule := ⟨"市、县城市道路管理行政部门", .source, "根据", "城市道路的类别", "定期公布市、区和县所管辖的城市道路范围"⟩
theorem rule_2a502540e6cd_4 (e : Evidence) :
    review check_2a502540e6cd_4 e = .met ↔ fulfilled check_2a502540e6cd_4 e :=
  met_iff check_2a502540e6cd_4 e
example : tests check_2a502540e6cd_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第七条（节选）　排水规划应当按照水环境保护的要求，
遵照依据核对
-/
def check_dab99ad0a425_7 : Rule := ⟨"排水规划", .source, "按照", "水环境", "保护的要求"⟩
theorem rule_dab99ad0a425_7 (e : Evidence) :
    review check_dab99ad0a425_7 e = .met ↔ fulfilled check_dab99ad0a425_7 e :=
  met_iff check_dab99ad0a425_7 e
example : tests check_dab99ad0a425_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第二十二条（节选）　市、县（区）人民政府应当根据国土空间规划、林业发展规划，综合考虑土地利用结构、土地适宜性等，
遵照依据核对
-/
def check_6de4a3562e15_22 : Rule := ⟨"市、县（区）人民政府", .source, "根据", "国土空间规划、林业发展规划", "综合考虑土地利用结构、土地适宜性等"⟩
theorem rule_6de4a3562e15_22 (e : Evidence) :
    review check_6de4a3562e15_22 e = .met ↔ fulfilled check_6de4a3562e15_22 e :=
  met_iff check_6de4a3562e15_22 e
example : tests check_6de4a3562e15_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第二十四条（节选）　住宅前期物业服务人应当通过招投标的方式选聘；
明示途径核对
-/
def check_59f22f234ef8_24 : Rule := ⟨"住宅前期物业服务人", .means, "通过", "招投标的方式", "选聘"⟩
theorem rule_59f22f234ef8_24 (e : Evidence) :
    review check_59f22f234ef8_24 e = .met ↔ fulfilled check_59f22f234ef8_24 e :=
  met_iff check_59f22f234ef8_24 e
example : tests check_59f22f234ef8_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第三十条（节选）　承接新建物业前，物业服务人和建设单位在新建小区竣工验收后，应当按照国家相关规定和前期物业服务合同的约定，共同对物业共用部位、共用设施设备进行查验。
遵照依据核对
-/
def check_59f22f234ef8_30 : Rule := ⟨"承接新建物业前，物业服务人和建设单位在新建小区竣工验收后，", .source, "按照", "国家相关规定和前期物业服务合同的约定", "共同对物业共用部位、共用设施设备进行查验"⟩
theorem rule_59f22f234ef8_30 (e : Evidence) :
    review check_59f22f234ef8_30 e = .met ↔ fulfilled check_59f22f234ef8_30 e :=
  met_iff check_59f22f234ef8_30 e
example : tests check_59f22f234ef8_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第二十条（节选）　产生厨余垃圾的经营者应当按照环境保护的有关规定，处理后投放；
遵照依据核对
-/
def check_5bd3e7a2b4f3_20 : Rule := ⟨"产生厨余垃圾的经营者", .source, "按照", "环境保护的有关规定", "处理后投放"⟩
theorem rule_5bd3e7a2b4f3_20 (e : Evidence) :
    review check_5bd3e7a2b4f3_20 e = .met ↔ fulfilled check_5bd3e7a2b4f3_20 e :=
  met_iff check_5bd3e7a2b4f3_20 e
example : tests check_5bd3e7a2b4f3_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第三十三条（节选）　审计、财政等部门应当按照规定，对科学技术经费使用情况进行监督检查。
遵照依据核对
-/
def check_a3d245287a44_33 : Rule := ⟨"审计、财政等部门", .source, "按照", "规定", "对科学技术经费使用情况进行监督检查"⟩
theorem rule_a3d245287a44_33 (e : Evidence) :
    review check_a3d245287a44_33 e = .met ↔ fulfilled check_a3d245287a44_33 e :=
  met_iff check_a3d245287a44_33 e
example : tests check_a3d245287a44_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第三十三条（节选）　建筑物的设计、建造和装修应当依照有关法律、法规的规定，采用节能型的建筑结构、材料、器具和产品，
遵照依据核对
-/
def check_8cf206011961_33 : Rule := ⟨"建筑物的设计、建造和装修", .source, "依照", "有关法律、法规的规定", "采用节能型的建筑结构、材料、器具和产品"⟩
theorem rule_8cf206011961_33 (e : Evidence) :
    review check_8cf206011961_33 e = .met ↔ fulfilled check_8cf206011961_33 e :=
  met_iff check_8cf206011961_33 e
example : tests check_8cf206011961_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文节选
第十四条（节选）　缴款义务人应当按照规定的时间、方式和标准缴纳非税收入。
遵照依据核对
-/
def check_4b58b5f2d0f0_14 : Rule := ⟨"缴款义务人", .source, "按照", "规定的时间、方式和标准", "缴纳非税收入"⟩
theorem rule_4b58b5f2d0f0_14 (e : Evidence) :
    review check_4b58b5f2d0f0_14 e = .met ↔ fulfilled check_4b58b5f2d0f0_14 e :=
  met_iff check_4b58b5f2d0f0_14 e
example : tests check_4b58b5f2d0f0_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
