import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第六十条（节选）　地方教育费附加实行专项资金管理，
制度运行与推行核对
-/
def check_94d3dd12bdde_60 : Rule :=
  ⟨"地方教育费附加", .stated, "", .operate, none, "专项资金管理"⟩
theorem rule_94d3dd12bdde_60 (e : Evidence) :
    review check_94d3dd12bdde_60 e = .matched ↔ confirmed check_94d3dd12bdde_60 e :=
  matched_iff check_94d3dd12bdde_60 e
example : tests check_94d3dd12bdde_60 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第二十八条（节选）　公路建设项目实行质量保修制度。
制度运行与推行核对
-/
def check_85b302223cfa_28 : Rule :=
  ⟨"公路建设项目", .stated, "", .operate, none, "质量保修制度"⟩
theorem rule_85b302223cfa_28 (e : Evidence) :
    review check_85b302223cfa_28 e = .matched ↔ confirmed check_85b302223cfa_28 e :=
  matched_iff check_85b302223cfa_28 e
example : tests check_85b302223cfa_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文节选
第十三条（节选）　农村生活垃圾管理实行责任人制度。
制度运行与推行核对
-/
def check_fb350007d8fa_13 : Rule :=
  ⟨"农村生活垃圾管理", .stated, "", .operate, none, "责任人制度"⟩
theorem rule_fb350007d8fa_13 (e : Evidence) :
    review check_fb350007d8fa_13 e = .matched ↔ confirmed check_fb350007d8fa_13 e :=
  matched_iff check_fb350007d8fa_13 e
example : tests check_fb350007d8fa_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第十五条（节选）　县级以上人民政府机关事务管理部门会同有关部门建立机关食堂反餐饮浪费工作成效评估和通报制度，
制度建设动作核对
-/
def check_6576b4bf35c6_15 : Rule :=
  ⟨"县级以上人民政府机关事务管理部门会同有关部门", .stated, "", .establish, none, "机关食堂反餐饮浪费工作成效评估和通报制度"⟩
theorem rule_6576b4bf35c6_15 (e : Evidence) :
    review check_6576b4bf35c6_15 e = .matched ↔ confirmed check_6576b4bf35c6_15 e :=
  matched_iff check_6576b4bf35c6_15 e
example : tests check_6576b4bf35c6_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第五十六条（节选）　规范性文件制定主体清单实行动态管理，
制度运行与推行核对
-/
def check_d8449a05defa_56 : Rule :=
  ⟨"规范性文件制定主体清单", .stated, "", .operate, none, "动态管理"⟩
theorem rule_d8449a05defa_56 (e : Evidence) :
    review check_d8449a05defa_56 e = .matched ↔ confirmed check_d8449a05defa_56 e :=
  matched_iff check_d8449a05defa_56 e
example : tests check_d8449a05defa_56 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第七条（节选）　县级以上人民政府应急管理部门依法对本行政区域内安全生产工作实施综合监督管理，
制度运行与推行核对
-/
def check_2c9bd9d35166_7 : Rule :=
  ⟨"县级以上人民政府应急管理部门依法对本行政区域内安全生产工作", .stated, "", .implement, none, "综合监督管理"⟩
theorem rule_2c9bd9d35166_7 (e : Evidence) :
    review check_2c9bd9d35166_7 e = .matched ↔ confirmed check_2c9bd9d35166_7 e :=
  matched_iff check_2c9bd9d35166_7 e
example : tests check_2c9bd9d35166_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第二十四条（节选）　工会建立劳动保障法律监督制度和劳动保护监督检查制度，
制度建设动作核对
-/
def check_78619d819541_24 : Rule :=
  ⟨"工会", .stated, "", .establish, none, "劳动保障法律监督制度和劳动保护监督检查制度"⟩
theorem rule_78619d819541_24 (e : Evidence) :
    review check_78619d819541_24 e = .matched ↔ confirmed check_78619d819541_24 e :=
  matched_iff check_78619d819541_24 e
example : tests check_78619d819541_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第七条（节选）　公益林和商品林实行分类经营管理，
制度运行与推行核对
-/
def check_f705b04fed9c_7 : Rule :=
  ⟨"公益林和商品林", .stated, "", .operate, none, "分类经营管理"⟩
theorem rule_f705b04fed9c_7 (e : Evidence) :
    review check_f705b04fed9c_7 e = .matched ↔ confirmed check_f705b04fed9c_7 e :=
  matched_iff check_f705b04fed9c_7 e
example : tests check_f705b04fed9c_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第二十三条（节选）　各有关部门实行防汛岗位责任制。
制度运行与推行核对
-/
def check_1f2c3ed51a00_23 : Rule :=
  ⟨"各有关部门", .stated, "", .operate, none, "防汛岗位责任制"⟩
theorem rule_1f2c3ed51a00_23 (e : Evidence) :
    review check_1f2c3ed51a00_23 e = .matched ↔ confirmed check_1f2c3ed51a00_23 e :=
  matched_iff check_1f2c3ed51a00_23 e
example : tests check_1f2c3ed51a00_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第三十一条（节选）　县级以上人民政府人力资源和社会保障部门建立就业服务举报投诉制度，
制度建设动作核对
-/
def check_dfe0c77d9a1e_31 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障部门", .stated, "", .establish, none, "就业服务举报投诉制度"⟩
theorem rule_dfe0c77d9a1e_31 (e : Evidence) :
    review check_dfe0c77d9a1e_31 e = .matched ↔ confirmed check_dfe0c77d9a1e_31 e :=
  matched_iff check_dfe0c77d9a1e_31 e
example : tests check_dfe0c77d9a1e_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第八条（节选）　平安建设实行领导责任制。
制度运行与推行核对
-/
def check_977271dc10d2_8 : Rule :=
  ⟨"平安建设", .stated, "", .operate, none, "领导责任制"⟩
theorem rule_977271dc10d2_8 (e : Evidence) :
    review check_977271dc10d2_8 e = .matched ↔ confirmed check_977271dc10d2_8 e :=
  matched_iff check_977271dc10d2_8 e
example : tests check_977271dc10d2_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第三十七条（节选）　建设工程实行质量保修制度。
制度运行与推行核对
-/
def check_40eb5e28222a_37 : Rule :=
  ⟨"建设工程", .stated, "", .operate, none, "质量保修制度"⟩
theorem rule_40eb5e28222a_37 (e : Evidence) :
    review check_40eb5e28222a_37 e = .matched ↔ confirmed check_40eb5e28222a_37 e :=
  matched_iff check_40eb5e28222a_37 e
example : tests check_40eb5e28222a_37 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第五十六条（节选）　县级以上人民政府及其有关部门建立健全数据纠纷多元化解机制，
制度建立和完善分项核对
-/
def check_178da1c14f8d_56 : Rule :=
  ⟨"县级以上人民政府及其有关部门", .stated, "", .establish, (some .strengthen), "数据纠纷多元化解机制"⟩
theorem rule_178da1c14f8d_56 (e : Evidence) :
    review check_178da1c14f8d_56 e = .matched ↔ confirmed check_178da1c14f8d_56 e :=
  matched_iff check_178da1c14f8d_56 e
example : tests check_178da1c14f8d_56 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第九条（节选）　选育、生产林木良种实行补贴制度。
制度运行与推行核对
-/
def check_72699bfb0296_9 : Rule :=
  ⟨"选育、生产林木良种", .stated, "", .operate, none, "补贴制度"⟩
theorem rule_72699bfb0296_9 (e : Evidence) :
    review check_72699bfb0296_9 e = .matched ↔ confirmed check_72699bfb0296_9 e :=
  matched_iff check_72699bfb0296_9 e
example : tests check_72699bfb0296_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第十四条（节选）　县级以上人民政府和有关部门应当建立和完善覆盖城乡残疾人的基本生活保障和服务制度，
制度建立和完善分项核对
-/
def check_f9605f80d088_14 : Rule :=
  ⟨"县级以上人民政府和有关部门", .duty, "", .establish, (some .improve), "覆盖城乡残疾人的基本生活保障和服务制度"⟩
theorem rule_f9605f80d088_14 (e : Evidence) :
    review check_f9605f80d088_14 e = .matched ↔ confirmed check_f9605f80d088_14 e :=
  matched_iff check_f9605f80d088_14 e
example : tests check_f9605f80d088_14 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .matched, .missing, .matched, .matched, .matched] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第二十七条（节选）　本省建立健全知识产权行政保护与司法保护、政府监管与行业自律、企业自治与社会监督相结合的知识产权保护体系，
制度建立和完善分项核对
-/
def check_564b468649c5_27 : Rule :=
  ⟨"本省", .stated, "", .establish, (some .strengthen), "知识产权行政保护与司法保护、政府监管与行业自律、企业自治与社会监督相结合的知识产权保护体系"⟩
theorem rule_564b468649c5_27 (e : Evidence) :
    review check_564b468649c5_27 e = .matched ↔ confirmed check_564b468649c5_27 e :=
  matched_iff check_564b468649c5_27 e
example : tests check_564b468649c5_27 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第十九条（节选）　受灾人员救助实行属地管理，
制度运行与推行核对
-/
def check_341d47226214_19 : Rule :=
  ⟨"受灾人员救助", .stated, "", .operate, none, "属地管理"⟩
theorem rule_341d47226214_19 (e : Evidence) :
    review check_341d47226214_19 e = .matched ↔ confirmed check_341d47226214_19 e :=
  matched_iff check_341d47226214_19 e
example : tests check_341d47226214_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第十七条（节选）　红色资源名录实行动态管理。
制度运行与推行核对
-/
def check_746700117999_17 : Rule :=
  ⟨"红色资源名录", .stated, "", .operate, none, "动态管理"⟩
theorem rule_746700117999_17 (e : Evidence) :
    review check_746700117999_17 e = .matched ↔ confirmed check_746700117999_17 e :=
  matched_iff check_746700117999_17 e
example : tests check_746700117999_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第二十三条（节选）　自然保护区管理机构对自然保护区实行环境质量监测制度，
制度运行与推行核对
-/
def check_a20a495ffee9_23 : Rule :=
  ⟨"自然保护区管理机构对自然保护区", .stated, "", .operate, none, "环境质量监测制度"⟩
theorem rule_a20a495ffee9_23 (e : Evidence) :
    review check_a20a495ffee9_23 e = .matched ↔ confirmed check_a20a495ffee9_23 e :=
  matched_iff check_a20a495ffee9_23 e
example : tests check_a20a495ffee9_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第四条（节选）　本省实行水资源刚性约束制度，
制度运行与推行核对
-/
def check_6a8723e49c97_4 : Rule :=
  ⟨"本省", .stated, "", .operate, none, "水资源刚性约束制度"⟩
theorem rule_6a8723e49c97_4 (e : Evidence) :
    review check_6a8723e49c97_4 e = .matched ↔ confirmed check_6a8723e49c97_4 e :=
  matched_iff check_6a8723e49c97_4 e
example : tests check_6a8723e49c97_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第十九条（节选）　县级以上人民政府水行政主管部门会同自然资源、生态环境等部门建立地下水监测工作协同和数据共享机制，
制度建设动作核对
-/
def check_6a8723e49c97_19 : Rule :=
  ⟨"县级以上人民政府水行政主管部门会同自然资源、生态环境等部门", .stated, "", .establish, none, "地下水监测工作协同和数据共享机制"⟩
theorem rule_6a8723e49c97_19 (e : Evidence) :
    review check_6a8723e49c97_19 e = .matched ↔ confirmed check_6a8723e49c97_19 e :=
  matched_iff check_6a8723e49c97_19 e
example : tests check_6a8723e49c97_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第二十一条（节选）　城镇居民生活用水和具备条件的农村居民生活用水实行阶梯水价制度；
制度运行与推行核对
-/
def check_6a8723e49c97_21 : Rule :=
  ⟨"城镇居民生活用水和具备条件的农村居民生活用水", .stated, "", .operate, none, "阶梯水价制度"⟩
theorem rule_6a8723e49c97_21 (e : Evidence) :
    review check_6a8723e49c97_21 e = .matched ↔ confirmed check_6a8723e49c97_21 e :=
  matched_iff check_6a8723e49c97_21 e
example : tests check_6a8723e49c97_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第二十二条（节选）　县级以上人民政府有关部门依法建立健全节水统计调查制度，
制度建立和完善分项核对
-/
def check_6a8723e49c97_22 : Rule :=
  ⟨"县级以上人民政府有关部门", .stated, "依法", .establish, (some .strengthen), "节水统计调查制度"⟩
theorem rule_6a8723e49c97_22 (e : Evidence) :
    review check_6a8723e49c97_22 e = .matched ↔ confirmed check_6a8723e49c97_22 e :=
  matched_iff check_6a8723e49c97_22 e
example : tests check_6a8723e49c97_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文节选
第十八条（节选）　城市居民生活用电、用气实行阶梯价格制度。
制度运行与推行核对
-/
def check_458f84237c09_18 : Rule :=
  ⟨"城市居民生活用电、用气", .stated, "", .operate, none, "阶梯价格制度"⟩
theorem rule_458f84237c09_18 (e : Evidence) :
    review check_458f84237c09_18 e = .matched ↔ confirmed check_458f84237c09_18 e :=
  matched_iff check_458f84237c09_18 e
example : tests check_458f84237c09_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第八十五条（节选）　本省实行黄河流域生态保护和高质量发展目标责任制和考核评价制度。
制度运行与推行核对
-/
def check_480693c61ae8_85 : Rule :=
  ⟨"本省", .stated, "", .operate, none, "黄河流域生态保护和高质量发展目标责任制和考核评价制度"⟩
theorem rule_480693c61ae8_85 (e : Evidence) :
    review check_480693c61ae8_85 e = .matched ↔ confirmed check_480693c61ae8_85 e :=
  matched_iff check_480693c61ae8_85 e
example : tests check_480693c61ae8_85 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
