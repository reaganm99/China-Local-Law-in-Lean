import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第三十八条（节选）　设区的市、旗县级人民代表大会的代表议案处理工作可以参照本办法执行。
可选参照与事项核对
-/
def check_6e1a6b7767d7_38 : Rule :=
  ⟨none, "设区的市、旗县级人民代表大会的代表议案处理工作", .optional, "本办法执行", false⟩
theorem rule_6e1a6b7767d7_38 (e : Evidence) :
    review check_6e1a6b7767d7_38 e = expected check_6e1a6b7767d7_38 ↔ applies check_6e1a6b7767d7_38 e :=
  conclusion_iff check_6e1a6b7767d7_38 e
example : tests check_6e1a6b7767d7_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第二条（节选）　本办法适用于自治区人民代表大会常务委员会行使职权范围内的任免事项。
直接适用与事项核对
-/
def check_297a9f0ac344_2 : Rule :=
  ⟨none, "自治区人民代表大会常务委员会行使职权范围内的任免事项", .direct, "本办法", false⟩
theorem rule_297a9f0ac344_2 (e : Evidence) :
    review check_297a9f0ac344_2 e = expected check_297a9f0ac344_2 ↔ applies check_297a9f0ac344_2 e :=
  conclusion_iff check_297a9f0ac344_2 e
example : tests check_297a9f0ac344_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a467c95326
原文节选
第二条（节选）　自治区人民代表大会常务委员会依法讨论决定本行政区域内的政治、经济、教育、科学、文化、卫生、生态环境保护、自然资源、城乡建设、民政、社会保障、民族等工作的重大事项和项目，适用本规定。
直接适用与事项核对
-/
def check_6adf3da2e57b_2 : Rule :=
  ⟨none, "自治区人民代表大会常务委员会依法讨论决定本行政区域内的政治、经济、教育、科学、文化、卫生、生态环境保护、自然资源、城乡建设、民政、社会保障、民族等工作的重大事项和项目", .direct, "本规定", false⟩
theorem rule_6adf3da2e57b_2 (e : Evidence) :
    review check_6adf3da2e57b_2 e = expected check_6adf3da2e57b_2 ↔ applies check_6adf3da2e57b_2 e :=
  conclusion_iff check_6adf3da2e57b_2 e
example : tests check_6adf3da2e57b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会询问和质询的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e362e52267
原文节选
第二条（节选）　自治区人民代表大会常务委员会询问和质询工作，适用本规定。
直接适用与事项核对
-/
def check_84ac6b8d23b8_2 : Rule :=
  ⟨none, "自治区人民代表大会常务委员会询问和质询工作", .direct, "本规定", false⟩
theorem rule_84ac6b8d23b8_2 (e : Evidence) :
    review check_84ac6b8d23b8_2 e = expected check_84ac6b8d23b8_2 ↔ applies check_84ac6b8d23b8_2 e :=
  conclusion_iff check_84ac6b8d23b8_2 e
example : tests check_84ac6b8d23b8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第四十九条（节选）　苏木乡镇人民政府对企业各种形式的出资所形成的国有资产的监督管理，参照本条例规定执行。
参照执行与事项核对
-/
def check_f2e590ff8ada_49 : Rule :=
  ⟨none, "苏木乡镇人民政府对企业各种形式的出资所形成的国有资产的监督管理", .byReference, "本条例规定执行", false⟩
theorem rule_f2e590ff8ada_49 (e : Evidence) :
    review check_f2e590ff8ada_49 e = expected check_f2e590ff8ada_49 ↔ applies check_f2e590ff8ada_49 e :=
  conclusion_iff check_f2e590ff8ada_49 e
example : tests check_f2e590ff8ada_49 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第四十二条（节选）　实行企业化管理的事业单位、社会组织开展工资集体协商参照本条例执行。
参照执行与事项核对
-/
def check_4a1dbb6d9782_42 : Rule :=
  ⟨none, "实行企业化管理的事业单位、社会组织开展工资集体协商", .byReference, "本条例执行", false⟩
theorem rule_4a1dbb6d9782_42 (e : Evidence) :
    review check_4a1dbb6d9782_42 e = expected check_4a1dbb6d9782_42 ↔ applies check_4a1dbb6d9782_42 e :=
  conclusion_iff check_4a1dbb6d9782_42 e
example : tests check_4a1dbb6d9782_42 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文节选
第三十条（节选）　事业单位的民主管理，参照本条例执行。
参照执行与事项核对
-/
def check_29dc5e47fe27_30 : Rule :=
  ⟨none, "事业单位的民主管理", .byReference, "本条例执行", false⟩
theorem rule_29dc5e47fe27_30 (e : Evidence) :
    review check_29dc5e47fe27_30 e = expected check_29dc5e47fe27_30 ↔ applies check_29dc5e47fe27_30 e :=
  conclusion_iff check_29dc5e47fe27_30 e
example : tests check_29dc5e47fe27_30 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第三十七条（节选）　实行企业化管理的事业单位、社会组织签订集体合同参照本条例执行。
参照执行与事项核对
-/
def check_71cb23cbecdd_37 : Rule :=
  ⟨none, "实行企业化管理的事业单位、社会组织签订集体合同", .byReference, "本条例执行", false⟩
theorem rule_71cb23cbecdd_37 (e : Evidence) :
    review check_71cb23cbecdd_37 e = expected check_71cb23cbecdd_37 ↔ applies check_71cb23cbecdd_37 e :=
  conclusion_iff check_71cb23cbecdd_37 e
example : tests check_71cb23cbecdd_37 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第二条（节选）　内蒙古自治区促进民族团结进步的各项活动，适用本条例。
直接适用与事项核对
-/
def check_097263a8fa0a_2 : Rule :=
  ⟨none, "内蒙古自治区促进民族团结进步的各项活动", .direct, "本条例", false⟩
theorem rule_097263a8fa0a_2 (e : Evidence) :
    review check_097263a8fa0a_2 e = expected check_097263a8fa0a_2 ↔ applies check_097263a8fa0a_2 e :=
  conclusion_iff check_097263a8fa0a_2 e
example : tests check_097263a8fa0a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第三条（节选）　本条例适用于元上都遗址及其周边生态、人文环境的保护、管理和利用。
直接适用与事项核对
-/
def check_853764cc5acd_3 : Rule :=
  ⟨none, "元上都遗址及其周边生态、人文环境的保护、管理和利用", .direct, "本条例", false⟩
theorem rule_853764cc5acd_3 (e : Evidence) :
    review check_853764cc5acd_3 e = expected check_853764cc5acd_3 ↔ applies check_853764cc5acd_3 e :=
  conclusion_iff check_853764cc5acd_3 e
example : tests check_853764cc5acd_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第二条（节选）　在自治区行政区域内组织开展全民健身活动的，适用本条例。
直接适用与事项核对
-/
def check_1ed447b22618_2 : Rule :=
  ⟨some "在自治区行政区域内", "组织开展全民健身活动的", .direct, "本条例", false⟩
theorem rule_1ed447b22618_2 (e : Evidence) :
    review check_1ed447b22618_2 e = expected check_1ed447b22618_2 ↔ applies check_1ed447b22618_2 e :=
  conclusion_iff check_1ed447b22618_2 e
example : tests check_1ed447b22618_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第四十六条（节选）　审判机关、检察机关、司法行政部门辅警的招聘、使用、管理监督和保障，参照本条例执行。
参照执行与事项核对
-/
def check_44d81e1be872_46 : Rule :=
  ⟨none, "审判机关、检察机关、司法行政部门辅警的招聘、使用、管理监督和保障", .byReference, "本条例执行", false⟩
theorem rule_44d81e1be872_46 (e : Evidence) :
    review check_44d81e1be872_46 e = expected check_44d81e1be872_46 ↔ applies check_44d81e1be872_46 e :=
  conclusion_iff check_44d81e1be872_46 e
example : tests check_44d81e1be872_46 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第五十三条（节选）　农村牧区道路建设的质量监督参照本条例执行。
参照执行与事项核对
-/
def check_a1c634755d37_53 : Rule :=
  ⟨none, "农村牧区道路建设的质量监督", .byReference, "本条例执行", false⟩
theorem rule_a1c634755d37_53 (e : Evidence) :
    review check_a1c634755d37_53 e = expected check_a1c634755d37_53 ↔ applies check_a1c634755d37_53 e :=
  conclusion_iff check_a1c634755d37_53 e
example : tests check_a1c634755d37_53 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第二条（节选）　在自治区行政区域内从事农村牧区饮用水供水工程的规划、建设、运行，水源和水质保护，供水用水以及相关的管理活动，适用本条例。
直接适用与事项核对
-/
def check_0448ab8b6778_2 : Rule :=
  ⟨some "在自治区行政区域内", "从事农村牧区饮用水供水工程的规划、建设、运行，水源和水质保护，供水用水以及相关的管理活动", .direct, "本条例", false⟩
theorem rule_0448ab8b6778_2 (e : Evidence) :
    review check_0448ab8b6778_2 e = expected check_0448ab8b6778_2 ↔ applies check_0448ab8b6778_2 e :=
  conclusion_iff check_0448ab8b6778_2 e
example : tests check_0448ab8b6778_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第五十九条（节选）　在诉讼活动之外，司法鉴定机构和司法鉴定人依法开展相关鉴定业务的，参照本条例规定执行。
参照执行与事项核对
-/
def check_0db48b5bed72_59 : Rule :=
  ⟨none, "在诉讼活动之外，司法鉴定机构和司法鉴定人依法开展相关鉴定业务的", .byReference, "本条例规定执行", false⟩
theorem rule_0db48b5bed72_59 (e : Evidence) :
    review check_0db48b5bed72_59 e = expected check_0db48b5bed72_59 ↔ applies check_0db48b5bed72_59 e :=
  conclusion_iff check_0db48b5bed72_59 e
example : tests check_0db48b5bed72_59 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第三十九条（节选）　在自治区城市规划区外国有土地上从事房地产开发经营，实施房地产开发经营监督管理，参照本条例执行。
参照执行与事项核对
-/
def check_d7887108c40f_39 : Rule :=
  ⟨none, "在自治区城市规划区外国有土地上从事房地产开发经营，实施房地产开发经营监督管理", .byReference, "本条例执行", false⟩
theorem rule_d7887108c40f_39 (e : Evidence) :
    review check_d7887108c40f_39 e = expected check_d7887108c40f_39 ↔ applies check_d7887108c40f_39 e :=
  conclusion_iff check_d7887108c40f_39 e
example : tests check_d7887108c40f_39 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5
原文节选
第二条（节选）　自治区行政区域内全面实施乡村振兴战略，开展促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡融合发展等活动，适用本办法。
直接适用与事项核对
-/
def check_fdeaff023468_2 : Rule :=
  ⟨some "自治区行政区域内", "全面实施乡村振兴战略，开展促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡融合发展等活动", .direct, "本办法", false⟩
theorem rule_fdeaff023468_2 (e : Evidence) :
    review check_fdeaff023468_2 e = expected check_fdeaff023468_2 ↔ applies check_fdeaff023468_2 e :=
  conclusion_iff check_fdeaff023468_2 e
example : tests check_fdeaff023468_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254
原文节选
第二十二条（节选）　外籍华人和香港、澳门同胞在自治区内定居的中国国籍眷属，其权益保护参照本办法执行。
参照执行与事项核对
-/
def check_a6b2de6fe3bb_22 : Rule :=
  ⟨none, "外籍华人和香港、澳门同胞在自治区内定居的中国国籍眷属，其权益保护", .byReference, "本办法执行", false⟩
theorem rule_a6b2de6fe3bb_22 (e : Evidence) :
    review check_a6b2de6fe3bb_22 e = expected check_a6b2de6fe3bb_22 ↔ applies check_a6b2de6fe3bb_22 e :=
  conclusion_iff check_a6b2de6fe3bb_22 e
example : tests check_a6b2de6fe3bb_22 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《内蒙古自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d
原文节选
第二十五条（节选）　学校和其他教育机构中的教育教学辅助人员、企业和社会力量举办的学校和教育机构中的教师和教育教学辅助人员，参照本办法执行。
参照执行与事项核对
-/
def check_ffca3d5b83f3_25 : Rule :=
  ⟨none, "学校和其他教育机构中的教育教学辅助人员、企业和社会力量举办的学校和教育机构中的教师和教育教学辅助人员", .byReference, "本办法执行", false⟩
theorem rule_ffca3d5b83f3_25 (e : Evidence) :
    review check_ffca3d5b83f3_25 e = expected check_ffca3d5b83f3_25 ↔ applies check_ffca3d5b83f3_25 e :=
  conclusion_iff check_ffca3d5b83f3_25 e
example : tests check_ffca3d5b83f3_25 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第二条（节选）　在自治区行政区域内开发、利用、节约、保护和管理水资源，防治水害，适用本办法。
直接适用与事项核对
-/
def check_f3810f119ebd_2 : Rule :=
  ⟨some "在自治区行政区域内", "开发、利用、节约、保护和管理水资源，防治水害", .direct, "本办法", false⟩
theorem rule_f3810f119ebd_2 (e : Evidence) :
    review check_f3810f119ebd_2 e = expected check_f3810f119ebd_2 ↔ applies check_f3810f119ebd_2 e :=
  conclusion_iff check_f3810f119ebd_2 e
example : tests check_f3810f119ebd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第六十五条（节选）　农牧民购买、使用直接用于农业、牧业生产的生产资料，参照本办法执行。
参照执行与事项核对
-/
def check_ea70e8b522a3_65 : Rule :=
  ⟨none, "农牧民购买、使用直接用于农业、牧业生产的生产资料", .byReference, "本办法执行", false⟩
theorem rule_ea70e8b522a3_65 (e : Evidence) :
    review check_ea70e8b522a3_65 e = expected check_ea70e8b522a3_65 ↔ applies check_ea70e8b522a3_65 e :=
  conclusion_iff check_ea70e8b522a3_65 e
example : tests check_ea70e8b522a3_65 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文节选
第二条（节选）　文娱、体育活动，正常的宗教活动及传统的民间习俗活动，不适用本办法。
排除适用与事项核对
-/
def check_c1c170cfee18_2 : Rule :=
  ⟨none, "文娱、体育活动，正常的宗教活动及传统的民间习俗活动", .exclude, "本办法", false⟩
theorem rule_c1c170cfee18_2 (e : Evidence) :
    review check_c1c170cfee18_2 e = expected check_c1c170cfee18_2 ↔ applies check_c1c170cfee18_2 e :=
  conclusion_iff check_c1c170cfee18_2 e
example : tests check_c1c170cfee18_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第一百一十条（节选）　继续教育、特殊教育参照本条例的有关规定执行。
参照执行与事项核对
-/
def check_b3f9693070ff_110 : Rule :=
  ⟨none, "继续教育、特殊教育", .byReference, "本条例的有关规定执行", true⟩
theorem rule_b3f9693070ff_110 (e : Evidence) :
    review check_b3f9693070ff_110 e = expected check_b3f9693070ff_110 ↔ applies check_b3f9693070ff_110 e :=
  conclusion_iff check_b3f9693070ff_110 e
example : tests check_b3f9693070ff_110 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《内蒙古自治区机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
原文节选
第四十四条（节选）　公益一类事业单位的机关运行保障工作参照本条例执行。
参照执行与事项核对
-/
def check_aee5d3896f66_44 : Rule :=
  ⟨none, "公益一类事业单位的机关运行保障工作", .byReference, "本条例执行", false⟩
theorem rule_aee5d3896f66_44 (e : Evidence) :
    review check_aee5d3896f66_44 e = expected check_aee5d3896f66_44 ↔ applies check_aee5d3896f66_44 e :=
  conclusion_iff check_aee5d3896f66_44 e
example : tests check_aee5d3896f66_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第三十三条（节选）　草种种质资源保护，草品种选育、引进，草种生产、经营、使用和管理等活动参照本条例执行。
参照执行与事项核对
-/
def check_740fc5c5dd7d_33 : Rule :=
  ⟨none, "草种种质资源保护，草品种选育、引进，草种生产、经营、使用和管理等活动", .byReference, "本条例执行", false⟩
theorem rule_740fc5c5dd7d_33 (e : Evidence) :
    review check_740fc5c5dd7d_33 e = expected check_740fc5c5dd7d_33 ↔ applies check_740fc5c5dd7d_33 e :=
  conclusion_iff check_740fc5c5dd7d_33 e
example : tests check_740fc5c5dd7d_33 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《内蒙古自治区查处生产和销售假冒伪劣商品行为的规定》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b8188712034
原文节选
第二条（节选）　建筑工程使用的建筑材料、建筑构配件、建筑设备、装饰装潢材料适用本规定。
直接适用与事项核对
-/
def check_2593753e4812_2 : Rule :=
  ⟨none, "建筑工程使用的建筑材料、建筑构配件、建筑设备、装饰装潢材料", .direct, "本规定", false⟩
theorem rule_2593753e4812_2 (e : Evidence) :
    review check_2593753e4812_2 e = expected check_2593753e4812_2 ↔ applies check_2593753e4812_2 e :=
  conclusion_iff check_2593753e4812_2 e
example : tests check_2593753e4812_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区水工程管理保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd8f461c58
原文节选
第十八条（节选）　集体和个人兴建的水工程的管理保护参照本办法执行。
参照执行与事项核对
-/
def check_8611bd47808c_18 : Rule :=
  ⟨none, "集体和个人兴建的水工程的管理保护", .byReference, "本办法执行", false⟩
theorem rule_8611bd47808c_18 (e : Evidence) :
    review check_8611bd47808c_18 e = expected check_8611bd47808c_18 ↔ applies check_8611bd47808c_18 e :=
  conclusion_iff check_8611bd47808c_18 e
example : tests check_8611bd47808c_18 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第二条（节选）　自治区行政区域内燃气规划建设、经营服务、使用管理、安全保障及其相关的监督管理，适用本条例。
直接适用与事项核对
-/
def check_ef5ac17367ca_2 : Rule :=
  ⟨some "自治区行政区域内", "燃气规划建设、经营服务、使用管理、安全保障及其相关的监督管理", .direct, "本条例", false⟩
theorem rule_ef5ac17367ca_2 (e : Evidence) :
    review check_ef5ac17367ca_2 e = expected check_ef5ac17367ca_2 ↔ applies check_ef5ac17367ca_2 e :=
  conclusion_iff check_ef5ac17367ca_2 e
example : tests check_ef5ac17367ca_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第四十三条（节选）　专用通信网中的电信设施建设和保护，参照本条例执行。
参照执行与事项核对
-/
def check_4ec95f7c3ceb_43 : Rule :=
  ⟨none, "专用通信网中的电信设施建设和保护", .byReference, "本条例执行", false⟩
theorem rule_4ec95f7c3ceb_43 (e : Evidence) :
    review check_4ec95f7c3ceb_43 e = expected check_4ec95f7c3ceb_43 ↔ applies check_4ec95f7c3ceb_43 e :=
  conclusion_iff check_4ec95f7c3ceb_43 e
example : tests check_4ec95f7c3ceb_43 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第二条（节选）　在自治区行政区域内勘查、开采矿产资源，开展矿区生态修复等活动，适用本条例。
直接适用与事项核对
-/
def check_4b2c6d067d90_2 : Rule :=
  ⟨some "在自治区行政区域内", "勘查、开采矿产资源，开展矿区生态修复等活动", .direct, "本条例", false⟩
theorem rule_4b2c6d067d90_2 (e : Evidence) :
    review check_4b2c6d067d90_2 e = expected check_4b2c6d067d90_2 ↔ applies check_4b2c6d067d90_2 e :=
  conclusion_iff check_4b2c6d067d90_2 e
example : tests check_4b2c6d067d90_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
