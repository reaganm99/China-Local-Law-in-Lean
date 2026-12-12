import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e0c05f06098e_32 : Rule := ⟨"e0c05f06098e_32", .criminal, "构成犯罪的"⟩
theorem rule_e0c05f06098e_32 (x : Evidence) :
    review check_e0c05f06098e_32 x = .criminal ↔ supported check_e0c05f06098e_32 x :=
  supported_iff check_e0c05f06098e_32 x
example : tests check_e0c05f06098e_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省东平湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb05764b4eb1
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_600ca6f4045e_30 : Rule := ⟨"600ca6f4045e_30", .criminal, "构成犯罪的"⟩
theorem rule_600ca6f4045e_30 (x : Evidence) :
    review check_600ca6f4045e_30 x = .criminal ↔ supported check_600ca6f4045e_30 x :=
  supported_iff check_600ca6f4045e_30 x
example : tests check_600ca6f4045e_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9f8bb10d99
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6e5a65df1ffb_58 : Rule := ⟨"6e5a65df1ffb_58", .criminal, "构成犯罪的"⟩
theorem rule_6e5a65df1ffb_58 (x : Evidence) :
    review check_6e5a65df1ffb_58 x = .criminal ↔ supported check_6e5a65df1ffb_58 x :=
  supported_iff check_6e5a65df1ffb_58 x
example : tests check_6e5a65df1ffb_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f5bceec54f28_49 : Rule := ⟨"f5bceec54f28_49", .criminal, "构成犯罪的"⟩
theorem rule_f5bceec54f28_49 (x : Evidence) :
    review check_f5bceec54f28_49 x = .criminal ↔ supported check_f5bceec54f28_49 x :=
  supported_iff check_f5bceec54f28_49 x
example : tests check_f5bceec54f28_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_15bfaf706842_37 : Rule := ⟨"15bfaf706842_37", .criminal, "构成犯罪的"⟩
theorem rule_15bfaf706842_37 (x : Evidence) :
    review check_15bfaf706842_37 x = .criminal ↔ supported check_15bfaf706842_37 x :=
  supported_iff check_15bfaf706842_37 x
example : tests check_15bfaf706842_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1322f8e03c76_58 : Rule := ⟨"1322f8e03c76_58", .criminal, "构成犯罪的"⟩
theorem rule_1322f8e03c76_58 (x : Evidence) :
    review check_1322f8e03c76_58 x = .criminal ↔ supported check_1322f8e03c76_58 x :=
  supported_iff check_1322f8e03c76_58 x
example : tests check_1322f8e03c76_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1322f8e03c76_59 : Rule := ⟨"1322f8e03c76_59", .criminal, "构成犯罪的"⟩
theorem rule_1322f8e03c76_59 (x : Evidence) :
    review check_1322f8e03c76_59 x = .criminal ↔ supported check_1322f8e03c76_59 x :=
  supported_iff check_1322f8e03c76_59 x
example : tests check_1322f8e03c76_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d4ffc7ba2a70_35 : Rule := ⟨"d4ffc7ba2a70_35", .criminal, "构成犯罪的"⟩
theorem rule_d4ffc7ba2a70_35 (x : Evidence) :
    review check_d4ffc7ba2a70_35 x = .criminal ↔ supported check_d4ffc7ba2a70_35 x :=
  supported_iff check_d4ffc7ba2a70_35 x
example : tests check_d4ffc7ba2a70_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c5d6378a7c8d_34 : Rule := ⟨"c5d6378a7c8d_34", .criminal, "构成犯罪的"⟩
theorem rule_c5d6378a7c8d_34 (x : Evidence) :
    review check_c5d6378a7c8d_34 x = .criminal ↔ supported check_c5d6378a7c8d_34 x :=
  supported_iff check_c5d6378a7c8d_34 x
example : tests check_c5d6378a7c8d_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282418f9664b
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_369c706ad985_23 : Rule := ⟨"369c706ad985_23", .criminal, "构成犯罪的"⟩
theorem rule_369c706ad985_23 (x : Evidence) :
    review check_369c706ad985_23 x = .criminal ↔ supported check_369c706ad985_23 x :=
  supported_iff check_369c706ad985_23 x
example : tests check_369c706ad985_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282418f9664b
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_369c706ad985_24 : Rule := ⟨"369c706ad985_24", .criminal, "构成犯罪的"⟩
theorem rule_369c706ad985_24 (x : Evidence) :
    review check_369c706ad985_24 x = .criminal ↔ supported check_369c706ad985_24 x :=
  supported_iff check_369c706ad985_24 x
example : tests check_369c706ad985_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6c39065599ce_65 : Rule := ⟨"6c39065599ce_65", .criminal, "构成犯罪的"⟩
theorem rule_6c39065599ce_65 (x : Evidence) :
    review check_6c39065599ce_65 x = .criminal ↔ supported check_6c39065599ce_65 x :=
  supported_iff check_6c39065599ce_65 x
example : tests check_6c39065599ce_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省传承弘扬沂蒙精神条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197871b10bd2624
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6418edba96e6_21 : Rule := ⟨"6418edba96e6_21", .criminal, "构成犯罪的"⟩
theorem rule_6418edba96e6_21 (x : Evidence) :
    review check_6418edba96e6_21 x = .criminal ↔ supported check_6418edba96e6_21 x :=
  supported_iff check_6418edba96e6_21 x
example : tests check_6418edba96e6_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第四十五条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_3c17d88d1e05_45 : Rule := ⟨"3c17d88d1e05_45", .judicial, "构成犯罪的"⟩
theorem rule_3c17d88d1e05_45 (x : Evidence) :
    review check_3c17d88d1e05_45 x = .judicial ↔ supported check_3c17d88d1e05_45 x :=
  supported_iff check_3c17d88d1e05_45 x
example : tests check_3c17d88d1e05_45 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e048484a5eee_43 : Rule := ⟨"e048484a5eee_43", .criminal, "构成犯罪的"⟩
theorem rule_e048484a5eee_43 (x : Evidence) :
    review check_e048484a5eee_43 x = .criminal ↔ supported check_e048484a5eee_43 x :=
  supported_iff check_e048484a5eee_43 x
example : tests check_e048484a5eee_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e32593167a61_41 : Rule := ⟨"e32593167a61_41", .criminal, "构成犯罪的"⟩
theorem rule_e32593167a61_41 (x : Evidence) :
    review check_e32593167a61_41 x = .criminal ↔ supported check_e32593167a61_41 x :=
  supported_iff check_e32593167a61_41 x
example : tests check_e32593167a61_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e295a5e49ce0_48 : Rule := ⟨"e295a5e49ce0_48", .criminal, "构成犯罪的"⟩
theorem rule_e295a5e49ce0_48 (x : Evidence) :
    review check_e295a5e49ce0_48 x = .criminal ↔ supported check_e295a5e49ce0_48 x :=
  supported_iff check_e295a5e49ce0_48 x
example : tests check_e295a5e49ce0_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e295a5e49ce0_50 : Rule := ⟨"e295a5e49ce0_50", .criminal, "构成犯罪的"⟩
theorem rule_e295a5e49ce0_50 (x : Evidence) :
    review check_e295a5e49ce0_50 x = .criminal ↔ supported check_e295a5e49ce0_50 x :=
  supported_iff check_e295a5e49ce0_50 x
example : tests check_e295a5e49ce0_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ee12b4ac75d_37 : Rule := ⟨"0ee12b4ac75d_37", .criminal, "构成犯罪的"⟩
theorem rule_0ee12b4ac75d_37 (x : Evidence) :
    review check_0ee12b4ac75d_37 x = .criminal ↔ supported check_0ee12b4ac75d_37 x :=
  supported_iff check_0ee12b4ac75d_37 x
example : tests check_0ee12b4ac75d_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ee12b4ac75d_38 : Rule := ⟨"0ee12b4ac75d_38", .criminal, "构成犯罪的"⟩
theorem rule_0ee12b4ac75d_38 (x : Evidence) :
    review check_0ee12b4ac75d_38 x = .criminal ↔ supported check_0ee12b4ac75d_38 x :=
  supported_iff check_0ee12b4ac75d_38 x
example : tests check_0ee12b4ac75d_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ee12b4ac75d_39 : Rule := ⟨"0ee12b4ac75d_39", .criminal, "构成犯罪的"⟩
theorem rule_0ee12b4ac75d_39 (x : Evidence) :
    review check_0ee12b4ac75d_39 x = .criminal ↔ supported check_0ee12b4ac75d_39 x :=
  supported_iff check_0ee12b4ac75d_39 x
example : tests check_0ee12b4ac75d_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2dc39b38b2df_44 : Rule := ⟨"2dc39b38b2df_44", .criminal, "构成犯罪的"⟩
theorem rule_2dc39b38b2df_44 (x : Evidence) :
    review check_2dc39b38b2df_44 x = .criminal ↔ supported check_2dc39b38b2df_44 x :=
  supported_iff check_2dc39b38b2df_44 x
example : tests check_2dc39b38b2df_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_04240c5e77a3_73 : Rule := ⟨"04240c5e77a3_73", .criminal, "构成犯罪的"⟩
theorem rule_04240c5e77a3_73 (x : Evidence) :
    review check_04240c5e77a3_73 x = .criminal ↔ supported check_04240c5e77a3_73 x :=
  supported_iff check_04240c5e77a3_73 x
example : tests check_04240c5e77a3_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cac238dd912a_34 : Rule := ⟨"cac238dd912a_34", .criminal, "构成犯罪的"⟩
theorem rule_cac238dd912a_34 (x : Evidence) :
    review check_cac238dd912a_34 x = .criminal ↔ supported check_cac238dd912a_34 x :=
  supported_iff check_cac238dd912a_34 x
example : tests check_cac238dd912a_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cac238dd912a_35 : Rule := ⟨"cac238dd912a_35", .criminal, "构成犯罪的"⟩
theorem rule_cac238dd912a_35 (x : Evidence) :
    review check_cac238dd912a_35 x = .criminal ↔ supported check_cac238dd912a_35 x :=
  supported_iff check_cac238dd912a_35 x
example : tests check_cac238dd912a_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第七十二条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f1aa2e44d4e4_72 : Rule := ⟨"f1aa2e44d4e4_72", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_f1aa2e44d4e4_72 (x : Evidence) :
    review check_f1aa2e44d4e4_72 x = .criminal ↔ supported check_f1aa2e44d4e4_72 x :=
  supported_iff check_f1aa2e44d4e4_72 x
example : tests check_f1aa2e44d4e4_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dc4831d2befc_49 : Rule := ⟨"dc4831d2befc_49", .criminal, "构成犯罪的"⟩
theorem rule_dc4831d2befc_49 (x : Evidence) :
    review check_dc4831d2befc_49 x = .criminal ↔ supported check_dc4831d2befc_49 x :=
  supported_iff check_dc4831d2befc_49 x
example : tests check_dc4831d2befc_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c8ff79c0c7bf_60 : Rule := ⟨"c8ff79c0c7bf_60", .criminal, "构成犯罪的"⟩
theorem rule_c8ff79c0c7bf_60 (x : Evidence) :
    review check_c8ff79c0c7bf_60 x = .criminal ↔ supported check_c8ff79c0c7bf_60 x :=
  supported_iff check_c8ff79c0c7bf_60 x
example : tests check_c8ff79c0c7bf_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_32692cda7987_33 : Rule := ⟨"32692cda7987_33", .criminal, "构成犯罪的"⟩
theorem rule_32692cda7987_33 (x : Evidence) :
    review check_32692cda7987_33 x = .criminal ↔ supported check_32692cda7987_33 x :=
  supported_iff check_32692cda7987_33 x
example : tests check_32692cda7987_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_32692cda7987_34 : Rule := ⟨"32692cda7987_34", .criminal, "构成犯罪的"⟩
theorem rule_32692cda7987_34 (x : Evidence) :
    review check_32692cda7987_34 x = .criminal ↔ supported check_32692cda7987_34 x :=
  supported_iff check_32692cda7987_34 x
example : tests check_32692cda7987_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文节选
第二十条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_7333a7e5c99c_20 : Rule := ⟨"7333a7e5c99c_20", .judicial, "构成犯罪的"⟩
theorem rule_7333a7e5c99c_20 (x : Evidence) :
    review check_7333a7e5c99c_20 x = .judicial ↔ supported check_7333a7e5c99c_20 x :=
  supported_iff check_7333a7e5c99c_20 x
example : tests check_7333a7e5c99c_20 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文节选
第二十三条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_7333a7e5c99c_23 : Rule := ⟨"7333a7e5c99c_23", .judicial, "构成犯罪的"⟩
theorem rule_7333a7e5c99c_23 (x : Evidence) :
    review check_7333a7e5c99c_23 x = .judicial ↔ supported check_7333a7e5c99c_23 x :=
  supported_iff check_7333a7e5c99c_23 x
example : tests check_7333a7e5c99c_23 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814e55a5588
原文节选
第十条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_d4b877a29718_10 : Rule := ⟨"d4b877a29718_10", .regulations, "法律、法规另有规定的"⟩
theorem rule_d4b877a29718_10 (x : Evidence) :
    review check_d4b877a29718_10 x = .follow ↔ supported check_d4b877a29718_10 x :=
  supported_iff check_d4b877a29718_10 x
example : tests check_d4b877a29718_10 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814e55a5588
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d4b877a29718_22 : Rule := ⟨"d4b877a29718_22", .criminal, "构成犯罪的"⟩
theorem rule_d4b877a29718_22 (x : Evidence) :
    review check_d4b877a29718_22 x = .criminal ↔ supported check_d4b877a29718_22 x :=
  supported_iff check_d4b877a29718_22 x
example : tests check_d4b877a29718_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814e55a5588
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d4b877a29718_23 : Rule := ⟨"d4b877a29718_23", .criminal, "构成犯罪的"⟩
theorem rule_d4b877a29718_23 (x : Evidence) :
    review check_d4b877a29718_23 x = .criminal ↔ supported check_d4b877a29718_23 x :=
  supported_iff check_d4b877a29718_23 x
example : tests check_d4b877a29718_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7912c8cb29ce_59 : Rule := ⟨"7912c8cb29ce_59", .criminal, "构成犯罪的"⟩
theorem rule_7912c8cb29ce_59 (x : Evidence) :
    review check_7912c8cb29ce_59 x = .criminal ↔ supported check_7912c8cb29ce_59 x :=
  supported_iff check_7912c8cb29ce_59 x
example : tests check_7912c8cb29ce_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd37acf5fbc1_32 : Rule := ⟨"bd37acf5fbc1_32", .criminal, "构成犯罪的"⟩
theorem rule_bd37acf5fbc1_32 (x : Evidence) :
    review check_bd37acf5fbc1_32 x = .criminal ↔ supported check_bd37acf5fbc1_32 x :=
  supported_iff check_bd37acf5fbc1_32 x
example : tests check_bd37acf5fbc1_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省南四湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a546a72250f
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_00050e7e710a_29 : Rule := ⟨"00050e7e710a_29", .criminal, "构成犯罪的"⟩
theorem rule_00050e7e710a_29 (x : Evidence) :
    review check_00050e7e710a_29 x = .criminal ↔ supported check_00050e7e710a_29 x :=
  supported_iff check_00050e7e710a_29 x
example : tests check_00050e7e710a_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fc34e37477a7_56 : Rule := ⟨"fc34e37477a7_56", .criminal, "构成犯罪的"⟩
theorem rule_fc34e37477a7_56 (x : Evidence) :
    review check_fc34e37477a7_56 x = .criminal ↔ supported check_fc34e37477a7_56 x :=
  supported_iff check_fc34e37477a7_56 x
example : tests check_fc34e37477a7_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_056e36bc6b07_48 : Rule := ⟨"056e36bc6b07_48", .criminal, "构成犯罪的"⟩
theorem rule_056e36bc6b07_48 (x : Evidence) :
    review check_056e36bc6b07_48 x = .criminal ↔ supported check_056e36bc6b07_48 x :=
  supported_iff check_056e36bc6b07_48 x
example : tests check_056e36bc6b07_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_056e36bc6b07_51 : Rule := ⟨"056e36bc6b07_51", .criminal, "构成犯罪的"⟩
theorem rule_056e36bc6b07_51 (x : Evidence) :
    review check_056e36bc6b07_51 x = .criminal ↔ supported check_056e36bc6b07_51 x :=
  supported_iff check_056e36bc6b07_51 x
example : tests check_056e36bc6b07_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第三十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_f9bad2dc8c42_32 : Rule := ⟨"f9bad2dc8c42_32", .judicial, "构成犯罪的"⟩
theorem rule_f9bad2dc8c42_32 (x : Evidence) :
    review check_f9bad2dc8c42_32 x = .judicial ↔ supported check_f9bad2dc8c42_32 x :=
  supported_iff check_f9bad2dc8c42_32 x
example : tests check_f9bad2dc8c42_32 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9bad2dc8c42_33 : Rule := ⟨"f9bad2dc8c42_33", .criminal, "构成犯罪的"⟩
theorem rule_f9bad2dc8c42_33 (x : Evidence) :
    review check_f9bad2dc8c42_33 x = .criminal ↔ supported check_f9bad2dc8c42_33 x :=
  supported_iff check_f9bad2dc8c42_33 x
example : tests check_f9bad2dc8c42_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8da92f8a6530_35 : Rule := ⟨"8da92f8a6530_35", .criminal, "构成犯罪的"⟩
theorem rule_8da92f8a6530_35 (x : Evidence) :
    review check_8da92f8a6530_35 x = .criminal ↔ supported check_8da92f8a6530_35 x :=
  supported_iff check_8da92f8a6530_35 x
example : tests check_8da92f8a6530_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_980f8451f170_59 : Rule := ⟨"980f8451f170_59", .criminal, "构成犯罪的"⟩
theorem rule_980f8451f170_59 (x : Evidence) :
    review check_980f8451f170_59 x = .criminal ↔ supported check_980f8451f170_59 x :=
  supported_iff check_980f8451f170_59 x
example : tests check_980f8451f170_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_980f8451f170_60 : Rule := ⟨"980f8451f170_60", .criminal, "构成犯罪的"⟩
theorem rule_980f8451f170_60 (x : Evidence) :
    review check_980f8451f170_60 x = .criminal ↔ supported check_980f8451f170_60 x :=
  supported_iff check_980f8451f170_60 x
example : tests check_980f8451f170_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e93f5c3223c4_45 : Rule := ⟨"e93f5c3223c4_45", .criminal, "构成犯罪的"⟩
theorem rule_e93f5c3223c4_45 (x : Evidence) :
    review check_e93f5c3223c4_45 x = .criminal ↔ supported check_e93f5c3223c4_45 x :=
  supported_iff check_e93f5c3223c4_45 x
example : tests check_e93f5c3223c4_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e93f5c3223c4_47 : Rule := ⟨"e93f5c3223c4_47", .criminal, "构成犯罪的"⟩
theorem rule_e93f5c3223c4_47 (x : Evidence) :
    review check_e93f5c3223c4_47 x = .criminal ↔ supported check_e93f5c3223c4_47 x :=
  supported_iff check_e93f5c3223c4_47 x
example : tests check_e93f5c3223c4_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e93f5c3223c4_48 : Rule := ⟨"e93f5c3223c4_48", .criminal, "构成犯罪的"⟩
theorem rule_e93f5c3223c4_48 (x : Evidence) :
    review check_e93f5c3223c4_48 x = .criminal ↔ supported check_e93f5c3223c4_48 x :=
  supported_iff check_e93f5c3223c4_48 x
example : tests check_e93f5c3223c4_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第七十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3bab600ae07f_76 : Rule := ⟨"3bab600ae07f_76", .criminal, "构成犯罪的"⟩
theorem rule_3bab600ae07f_76 (x : Evidence) :
    review check_3bab600ae07f_76 x = .criminal ↔ supported check_3bab600ae07f_76 x :=
  supported_iff check_3bab600ae07f_76 x
example : tests check_3bab600ae07f_76 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_071ecaa0feff_52 : Rule := ⟨"071ecaa0feff_52", .criminal, "构成犯罪的"⟩
theorem rule_071ecaa0feff_52 (x : Evidence) :
    review check_071ecaa0feff_52 x = .criminal ↔ supported check_071ecaa0feff_52 x :=
  supported_iff check_071ecaa0feff_52 x
example : tests check_071ecaa0feff_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ea48909bb21a_25 : Rule := ⟨"ea48909bb21a_25", .criminal, "构成犯罪的"⟩
theorem rule_ea48909bb21a_25 (x : Evidence) :
    review check_ea48909bb21a_25 x = .criminal ↔ supported check_ea48909bb21a_25 x :=
  supported_iff check_ea48909bb21a_25 x
example : tests check_ea48909bb21a_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_64e2ab4459f9_43 : Rule := ⟨"64e2ab4459f9_43", .criminal, "构成犯罪的"⟩
theorem rule_64e2ab4459f9_43 (x : Evidence) :
    review check_64e2ab4459f9_43 x = .criminal ↔ supported check_64e2ab4459f9_43 x :=
  supported_iff check_64e2ab4459f9_43 x
example : tests check_64e2ab4459f9_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3bf4cc48da8f_28 : Rule := ⟨"3bf4cc48da8f_28", .criminal, "构成犯罪的"⟩
theorem rule_3bf4cc48da8f_28 (x : Evidence) :
    review check_3bf4cc48da8f_28 x = .criminal ↔ supported check_3bf4cc48da8f_28 x :=
  supported_iff check_3bf4cc48da8f_28 x
example : tests check_3bf4cc48da8f_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3a96df763123_50 : Rule := ⟨"3a96df763123_50", .criminal, "构成犯罪的"⟩
theorem rule_3a96df763123_50 (x : Evidence) :
    review check_3a96df763123_50 x = .criminal ↔ supported check_3a96df763123_50 x :=
  supported_iff check_3a96df763123_50 x
example : tests check_3a96df763123_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4a21d4f72ac0_67 : Rule := ⟨"4a21d4f72ac0_67", .criminal, "构成犯罪的"⟩
theorem rule_4a21d4f72ac0_67 (x : Evidence) :
    review check_4a21d4f72ac0_67 x = .criminal ↔ supported check_4a21d4f72ac0_67 x :=
  supported_iff check_4a21d4f72ac0_67 x
example : tests check_4a21d4f72ac0_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4a21d4f72ac0_68 : Rule := ⟨"4a21d4f72ac0_68", .criminal, "构成犯罪的"⟩
theorem rule_4a21d4f72ac0_68 (x : Evidence) :
    review check_4a21d4f72ac0_68 x = .criminal ↔ supported check_4a21d4f72ac0_68 x :=
  supported_iff check_4a21d4f72ac0_68 x
example : tests check_4a21d4f72ac0_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第七十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1aa457435d95_75 : Rule := ⟨"1aa457435d95_75", .criminal, "构成犯罪的"⟩
theorem rule_1aa457435d95_75 (x : Evidence) :
    review check_1aa457435d95_75 x = .criminal ↔ supported check_1aa457435d95_75 x :=
  supported_iff check_1aa457435d95_75 x
example : tests check_1aa457435d95_75 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_a9a199b748f7_60 : Rule := ⟨"a9a199b748f7_60", .criminal, "构成犯罪的"⟩
theorem rule_a9a199b748f7_60 (x : Evidence) :
    review check_a9a199b748f7_60 x = .criminal ↔ supported check_a9a199b748f7_60 x :=
  supported_iff check_a9a199b748f7_60 x
example : tests check_a9a199b748f7_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a63d5fe1ef8c_49 : Rule := ⟨"a63d5fe1ef8c_49", .criminal, "构成犯罪的"⟩
theorem rule_a63d5fe1ef8c_49 (x : Evidence) :
    review check_a63d5fe1ef8c_49 x = .criminal ↔ supported check_a63d5fe1ef8c_49 x :=
  supported_iff check_a63d5fe1ef8c_49 x
example : tests check_a63d5fe1ef8c_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a63d5fe1ef8c_53 : Rule := ⟨"a63d5fe1ef8c_53", .criminal, "构成犯罪的"⟩
theorem rule_a63d5fe1ef8c_53 (x : Evidence) :
    review check_a63d5fe1ef8c_53 x = .criminal ↔ supported check_a63d5fe1ef8c_53 x :=
  supported_iff check_a63d5fe1ef8c_53 x
example : tests check_a63d5fe1ef8c_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7c497a7af6eb_54 : Rule := ⟨"7c497a7af6eb_54", .criminal, "构成犯罪的"⟩
theorem rule_7c497a7af6eb_54 (x : Evidence) :
    review check_7c497a7af6eb_54 x = .criminal ↔ supported check_7c497a7af6eb_54 x :=
  supported_iff check_7c497a7af6eb_54 x
example : tests check_7c497a7af6eb_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第二十九条（节选）　法律另有规定的，从其规定。
法律转致
-/
def check_cc2341f87d88_29 : Rule := ⟨"cc2341f87d88_29", .statutes, "法律另有规定的"⟩
theorem rule_cc2341f87d88_29 (x : Evidence) :
    review check_cc2341f87d88_29 x = .follow ↔ supported check_cc2341f87d88_29 x :=
  supported_iff check_cc2341f87d88_29 x
example : tests check_cc2341f87d88_29 =
    [.outside, .follow, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cc2341f87d88_31 : Rule := ⟨"cc2341f87d88_31", .criminal, "构成犯罪的"⟩
theorem rule_cc2341f87d88_31 (x : Evidence) :
    review check_cc2341f87d88_31 x = .criminal ↔ supported check_cc2341f87d88_31 x :=
  supported_iff check_cc2341f87d88_31 x
example : tests check_cc2341f87d88_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ff7f1656ee46_44 : Rule := ⟨"ff7f1656ee46_44", .criminal, "构成犯罪的"⟩
theorem rule_ff7f1656ee46_44 (x : Evidence) :
    review check_ff7f1656ee46_44 x = .criminal ↔ supported check_ff7f1656ee46_44 x :=
  supported_iff check_ff7f1656ee46_44 x
example : tests check_ff7f1656ee46_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_feb9c044a4c4_55 : Rule := ⟨"feb9c044a4c4_55", .criminal, "构成犯罪的"⟩
theorem rule_feb9c044a4c4_55 (x : Evidence) :
    review check_feb9c044a4c4_55 x = .criminal ↔ supported check_feb9c044a4c4_55 x :=
  supported_iff check_feb9c044a4c4_55 x
example : tests check_feb9c044a4c4_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b99f33e7e036_43 : Rule := ⟨"b99f33e7e036_43", .criminal, "构成犯罪的"⟩
theorem rule_b99f33e7e036_43 (x : Evidence) :
    review check_b99f33e7e036_43 x = .criminal ↔ supported check_b99f33e7e036_43 x :=
  supported_iff check_b99f33e7e036_43 x
example : tests check_b99f33e7e036_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f44f060c38a5_34 : Rule := ⟨"f44f060c38a5_34", .criminal, "构成犯罪的"⟩
theorem rule_f44f060c38a5_34 (x : Evidence) :
    review check_f44f060c38a5_34 x = .criminal ↔ supported check_f44f060c38a5_34 x :=
  supported_iff check_f44f060c38a5_34 x
example : tests check_f44f060c38a5_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f44f060c38a5_36 : Rule := ⟨"f44f060c38a5_36", .criminal, "构成犯罪的"⟩
theorem rule_f44f060c38a5_36 (x : Evidence) :
    review check_f44f060c38a5_36 x = .criminal ↔ supported check_f44f060c38a5_36 x :=
  supported_iff check_f44f060c38a5_36 x
example : tests check_f44f060c38a5_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0a7041358959_27 : Rule := ⟨"0a7041358959_27", .criminal, "构成犯罪的"⟩
theorem rule_0a7041358959_27 (x : Evidence) :
    review check_0a7041358959_27 x = .criminal ↔ supported check_0a7041358959_27 x :=
  supported_iff check_0a7041358959_27 x
example : tests check_0a7041358959_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0a7041358959_28 : Rule := ⟨"0a7041358959_28", .criminal, "构成犯罪的"⟩
theorem rule_0a7041358959_28 (x : Evidence) :
    review check_0a7041358959_28 x = .criminal ↔ supported check_0a7041358959_28 x :=
  supported_iff check_0a7041358959_28 x
example : tests check_0a7041358959_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0a7041358959_29 : Rule := ⟨"0a7041358959_29", .criminal, "构成犯罪的"⟩
theorem rule_0a7041358959_29 (x : Evidence) :
    review check_0a7041358959_29 x = .criminal ↔ supported check_0a7041358959_29 x :=
  supported_iff check_0a7041358959_29 x
example : tests check_0a7041358959_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0a7041358959_30 : Rule := ⟨"0a7041358959_30", .criminal, "构成犯罪的"⟩
theorem rule_0a7041358959_30 (x : Evidence) :
    review check_0a7041358959_30 x = .criminal ↔ supported check_0a7041358959_30 x :=
  supported_iff check_0a7041358959_30 x
example : tests check_0a7041358959_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第六十八条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_f8d99323e4e3_68 : Rule := ⟨"f8d99323e4e3_68", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_f8d99323e4e3_68 (x : Evidence) :
    review check_f8d99323e4e3_68 x = .follow ↔ supported check_f8d99323e4e3_68 x :=
  supported_iff check_f8d99323e4e3_68 x
example : tests check_f8d99323e4e3_68 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第七十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f8d99323e4e3_79 : Rule := ⟨"f8d99323e4e3_79", .criminal, "构成犯罪的"⟩
theorem rule_f8d99323e4e3_79 (x : Evidence) :
    review check_f8d99323e4e3_79 x = .criminal ↔ supported check_f8d99323e4e3_79 x :=
  supported_iff check_f8d99323e4e3_79 x
example : tests check_f8d99323e4e3_79 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4f44749c8740_32 : Rule := ⟨"4f44749c8740_32", .criminal, "构成犯罪的"⟩
theorem rule_4f44749c8740_32 (x : Evidence) :
    review check_4f44749c8740_32 x = .criminal ↔ supported check_4f44749c8740_32 x :=
  supported_iff check_4f44749c8740_32 x
example : tests check_4f44749c8740_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_765f52c60101_42 : Rule := ⟨"765f52c60101_42", .criminal, "构成犯罪的"⟩
theorem rule_765f52c60101_42 (x : Evidence) :
    review check_765f52c60101_42 x = .criminal ↔ supported check_765f52c60101_42 x :=
  supported_iff check_765f52c60101_42 x
example : tests check_765f52c60101_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b44000a27e24_65 : Rule := ⟨"b44000a27e24_65", .criminal, "构成犯罪的"⟩
theorem rule_b44000a27e24_65 (x : Evidence) :
    review check_b44000a27e24_65 x = .criminal ↔ supported check_b44000a27e24_65 x :=
  supported_iff check_b44000a27e24_65 x
example : tests check_b44000a27e24_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b44000a27e24_70 : Rule := ⟨"b44000a27e24_70", .criminal, "构成犯罪的"⟩
theorem rule_b44000a27e24_70 (x : Evidence) :
    review check_b44000a27e24_70 x = .criminal ↔ supported check_b44000a27e24_70 x :=
  supported_iff check_b44000a27e24_70 x
example : tests check_b44000a27e24_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6d6846166020_27 : Rule := ⟨"6d6846166020_27", .criminal, "构成犯罪的"⟩
theorem rule_6d6846166020_27 (x : Evidence) :
    review check_6d6846166020_27 x = .criminal ↔ supported check_6d6846166020_27 x :=
  supported_iff check_6d6846166020_27 x
example : tests check_6d6846166020_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6d8e39b17234_44 : Rule := ⟨"6d8e39b17234_44", .criminal, "构成犯罪的"⟩
theorem rule_6d8e39b17234_44 (x : Evidence) :
    review check_6d8e39b17234_44 x = .criminal ↔ supported check_6d8e39b17234_44 x :=
  supported_iff check_6d8e39b17234_44 x
example : tests check_6d8e39b17234_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_18d6218f977b_38 : Rule := ⟨"18d6218f977b_38", .criminal, "构成犯罪的"⟩
theorem rule_18d6218f977b_38 (x : Evidence) :
    review check_18d6218f977b_38 x = .criminal ↔ supported check_18d6218f977b_38 x :=
  supported_iff check_18d6218f977b_38 x
example : tests check_18d6218f977b_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_91da483a32ec_31 : Rule := ⟨"91da483a32ec_31", .criminal, "构成犯罪的"⟩
theorem rule_91da483a32ec_31 (x : Evidence) :
    review check_91da483a32ec_31 x = .criminal ↔ supported check_91da483a32ec_31 x :=
  supported_iff check_91da483a32ec_31 x
example : tests check_91da483a32ec_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_91da483a32ec_32 : Rule := ⟨"91da483a32ec_32", .criminal, "构成犯罪的"⟩
theorem rule_91da483a32ec_32 (x : Evidence) :
    review check_91da483a32ec_32 x = .criminal ↔ supported check_91da483a32ec_32 x :=
  supported_iff check_91da483a32ec_32 x
example : tests check_91da483a32ec_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_95a1acd2776b_49 : Rule := ⟨"95a1acd2776b_49", .criminal, "构成犯罪的"⟩
theorem rule_95a1acd2776b_49 (x : Evidence) :
    review check_95a1acd2776b_49 x = .criminal ↔ supported check_95a1acd2776b_49 x :=
  supported_iff check_95a1acd2776b_49 x
example : tests check_95a1acd2776b_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_95a1acd2776b_51 : Rule := ⟨"95a1acd2776b_51", .criminal, "构成犯罪的"⟩
theorem rule_95a1acd2776b_51 (x : Evidence) :
    review check_95a1acd2776b_51 x = .criminal ↔ supported check_95a1acd2776b_51 x :=
  supported_iff check_95a1acd2776b_51 x
example : tests check_95a1acd2776b_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_65ecae6791f3_31 : Rule := ⟨"65ecae6791f3_31", .criminal, "构成犯罪的"⟩
theorem rule_65ecae6791f3_31 (x : Evidence) :
    review check_65ecae6791f3_31 x = .criminal ↔ supported check_65ecae6791f3_31 x :=
  supported_iff check_65ecae6791f3_31 x
example : tests check_65ecae6791f3_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_65ecae6791f3_32 : Rule := ⟨"65ecae6791f3_32", .criminal, "构成犯罪的"⟩
theorem rule_65ecae6791f3_32 (x : Evidence) :
    review check_65ecae6791f3_32 x = .criminal ↔ supported check_65ecae6791f3_32 x :=
  supported_iff check_65ecae6791f3_32 x
example : tests check_65ecae6791f3_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_81e5af9cff7a_61 : Rule := ⟨"81e5af9cff7a_61", .criminal, "构成犯罪的"⟩
theorem rule_81e5af9cff7a_61 (x : Evidence) :
    review check_81e5af9cff7a_61 x = .criminal ↔ supported check_81e5af9cff7a_61 x :=
  supported_iff check_81e5af9cff7a_61 x
example : tests check_81e5af9cff7a_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_81e5af9cff7a_62 : Rule := ⟨"81e5af9cff7a_62", .criminal, "构成犯罪的"⟩
theorem rule_81e5af9cff7a_62 (x : Evidence) :
    review check_81e5af9cff7a_62 x = .criminal ↔ supported check_81e5af9cff7a_62 x :=
  supported_iff check_81e5af9cff7a_62 x
example : tests check_81e5af9cff7a_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bf4fbe9dcf81_68 : Rule := ⟨"bf4fbe9dcf81_68", .criminal, "构成犯罪的"⟩
theorem rule_bf4fbe9dcf81_68 (x : Evidence) :
    review check_bf4fbe9dcf81_68 x = .criminal ↔ supported check_bf4fbe9dcf81_68 x :=
  supported_iff check_bf4fbe9dcf81_68 x
example : tests check_bf4fbe9dcf81_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bf4fbe9dcf81_69 : Rule := ⟨"bf4fbe9dcf81_69", .criminal, "构成犯罪的"⟩
theorem rule_bf4fbe9dcf81_69 (x : Evidence) :
    review check_bf4fbe9dcf81_69 x = .criminal ↔ supported check_bf4fbe9dcf81_69 x :=
  supported_iff check_bf4fbe9dcf81_69 x
example : tests check_bf4fbe9dcf81_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_64bbfdf49564_53 : Rule := ⟨"64bbfdf49564_53", .criminal, "构成犯罪的"⟩
theorem rule_64bbfdf49564_53 (x : Evidence) :
    review check_64bbfdf49564_53 x = .criminal ↔ supported check_64bbfdf49564_53 x :=
  supported_iff check_64bbfdf49564_53 x
example : tests check_64bbfdf49564_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第七十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bb709dcc5de3_79 : Rule := ⟨"bb709dcc5de3_79", .criminal, "构成犯罪的"⟩
theorem rule_bb709dcc5de3_79 (x : Evidence) :
    review check_bb709dcc5de3_79 x = .criminal ↔ supported check_bb709dcc5de3_79 x :=
  supported_iff check_bb709dcc5de3_79 x
example : tests check_bb709dcc5de3_79 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8020718a9deb_34 : Rule := ⟨"8020718a9deb_34", .criminal, "构成犯罪的"⟩
theorem rule_8020718a9deb_34 (x : Evidence) :
    review check_8020718a9deb_34 x = .criminal ↔ supported check_8020718a9deb_34 x :=
  supported_iff check_8020718a9deb_34 x
example : tests check_8020718a9deb_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省村务公开条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe526532e29
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_73c4da83116c_23 : Rule := ⟨"73c4da83116c_23", .criminal, "构成犯罪的"⟩
theorem rule_73c4da83116c_23 (x : Evidence) :
    review check_73c4da83116c_23 x = .criminal ↔ supported check_73c4da83116c_23 x :=
  supported_iff check_73c4da83116c_23 x
example : tests check_73c4da83116c_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9a2c971c9263_38 : Rule := ⟨"9a2c971c9263_38", .criminal, "构成犯罪的"⟩
theorem rule_9a2c971c9263_38 (x : Evidence) :
    review check_9a2c971c9263_38 x = .criminal ↔ supported check_9a2c971c9263_38 x :=
  supported_iff check_9a2c971c9263_38 x
example : tests check_9a2c971c9263_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_053f8eff7652_37 : Rule := ⟨"053f8eff7652_37", .criminal, "构成犯罪的"⟩
theorem rule_053f8eff7652_37 (x : Evidence) :
    review check_053f8eff7652_37 x = .criminal ↔ supported check_053f8eff7652_37 x :=
  supported_iff check_053f8eff7652_37 x
example : tests check_053f8eff7652_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3fb46c567450_65 : Rule := ⟨"3fb46c567450_65", .criminal, "构成犯罪的"⟩
theorem rule_3fb46c567450_65 (x : Evidence) :
    review check_3fb46c567450_65 x = .criminal ↔ supported check_3fb46c567450_65 x :=
  supported_iff check_3fb46c567450_65 x
example : tests check_3fb46c567450_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a9a5c0a9a0a5_44 : Rule := ⟨"a9a5c0a9a0a5_44", .criminal, "构成犯罪的"⟩
theorem rule_a9a5c0a9a0a5_44 (x : Evidence) :
    review check_a9a5c0a9a0a5_44 x = .criminal ↔ supported check_a9a5c0a9a0a5_44 x :=
  supported_iff check_a9a5c0a9a0a5_44 x
example : tests check_a9a5c0a9a0a5_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_84990a8038d7_60 : Rule := ⟨"84990a8038d7_60", .criminal, "构成犯罪的"⟩
theorem rule_84990a8038d7_60 (x : Evidence) :
    review check_84990a8038d7_60 x = .criminal ↔ supported check_84990a8038d7_60 x :=
  supported_iff check_84990a8038d7_60 x
example : tests check_84990a8038d7_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_84990a8038d7_61 : Rule := ⟨"84990a8038d7_61", .criminal, "构成犯罪的"⟩
theorem rule_84990a8038d7_61 (x : Evidence) :
    review check_84990a8038d7_61 x = .criminal ↔ supported check_84990a8038d7_61 x :=
  supported_iff check_84990a8038d7_61 x
example : tests check_84990a8038d7_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c2914e3a6f34_47 : Rule := ⟨"c2914e3a6f34_47", .criminal, "构成犯罪的"⟩
theorem rule_c2914e3a6f34_47 (x : Evidence) :
    review check_c2914e3a6f34_47 x = .criminal ↔ supported check_c2914e3a6f34_47 x :=
  supported_iff check_c2914e3a6f34_47 x
example : tests check_c2914e3a6f34_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_be691cf34257_55 : Rule := ⟨"be691cf34257_55", .criminal, "构成犯罪的"⟩
theorem rule_be691cf34257_55 (x : Evidence) :
    review check_be691cf34257_55 x = .criminal ↔ supported check_be691cf34257_55 x :=
  supported_iff check_be691cf34257_55 x
example : tests check_be691cf34257_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_766ff4c17d8e_42 : Rule := ⟨"766ff4c17d8e_42", .criminal, "构成犯罪的"⟩
theorem rule_766ff4c17d8e_42 (x : Evidence) :
    review check_766ff4c17d8e_42 x = .criminal ↔ supported check_766ff4c17d8e_42 x :=
  supported_iff check_766ff4c17d8e_42 x
example : tests check_766ff4c17d8e_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3551adf0959_31 : Rule := ⟨"a3551adf0959_31", .criminal, "构成犯罪的"⟩
theorem rule_a3551adf0959_31 (x : Evidence) :
    review check_a3551adf0959_31 x = .criminal ↔ supported check_a3551adf0959_31 x :=
  supported_iff check_a3551adf0959_31 x
example : tests check_a3551adf0959_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b778c354ebb3_51 : Rule := ⟨"b778c354ebb3_51", .criminal, "构成犯罪的"⟩
theorem rule_b778c354ebb3_51 (x : Evidence) :
    review check_b778c354ebb3_51 x = .criminal ↔ supported check_b778c354ebb3_51 x :=
  supported_iff check_b778c354ebb3_51 x
example : tests check_b778c354ebb3_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b778c354ebb3_55 : Rule := ⟨"b778c354ebb3_55", .criminal, "构成犯罪的"⟩
theorem rule_b778c354ebb3_55 (x : Evidence) :
    review check_b778c354ebb3_55 x = .criminal ↔ supported check_b778c354ebb3_55 x :=
  supported_iff check_b778c354ebb3_55 x
example : tests check_b778c354ebb3_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省海上牧场条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fe5284d3401
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_76ff1c197754_24 : Rule := ⟨"76ff1c197754_24", .criminal, "构成犯罪的"⟩
theorem rule_76ff1c197754_24 (x : Evidence) :
    review check_76ff1c197754_24 x = .criminal ↔ supported check_76ff1c197754_24 x :=
  supported_iff check_76ff1c197754_24 x
example : tests check_76ff1c197754_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第八十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4ff885f9e29d_80 : Rule := ⟨"4ff885f9e29d_80", .criminal, "构成犯罪的"⟩
theorem rule_4ff885f9e29d_80 (x : Evidence) :
    review check_4ff885f9e29d_80 x = .criminal ↔ supported check_4ff885f9e29d_80 x :=
  supported_iff check_4ff885f9e29d_80 x
example : tests check_4ff885f9e29d_80 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_34e1f9b0d3fe_24 : Rule := ⟨"34e1f9b0d3fe_24", .criminal, "构成犯罪的"⟩
theorem rule_34e1f9b0d3fe_24 (x : Evidence) :
    review check_34e1f9b0d3fe_24 x = .criminal ↔ supported check_34e1f9b0d3fe_24 x :=
  supported_iff check_34e1f9b0d3fe_24 x
example : tests check_34e1f9b0d3fe_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ebc87b257b5
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b88a6d440bb4_29 : Rule := ⟨"b88a6d440bb4_29", .criminal, "构成犯罪的"⟩
theorem rule_b88a6d440bb4_29 (x : Evidence) :
    review check_b88a6d440bb4_29 x = .criminal ↔ supported check_b88a6d440bb4_29 x :=
  supported_iff check_b88a6d440bb4_29 x
example : tests check_b88a6d440bb4_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e416b85a7b66_51 : Rule := ⟨"e416b85a7b66_51", .criminal, "构成犯罪的"⟩
theorem rule_e416b85a7b66_51 (x : Evidence) :
    review check_e416b85a7b66_51 x = .criminal ↔ supported check_e416b85a7b66_51 x :=
  supported_iff check_e416b85a7b66_51 x
example : tests check_e416b85a7b66_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ed4cfe40233d_44 : Rule := ⟨"ed4cfe40233d_44", .criminal, "构成犯罪的"⟩
theorem rule_ed4cfe40233d_44 (x : Evidence) :
    review check_ed4cfe40233d_44 x = .criminal ↔ supported check_ed4cfe40233d_44 x :=
  supported_iff check_ed4cfe40233d_44 x
example : tests check_ed4cfe40233d_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_199caf521fb5_42 : Rule := ⟨"199caf521fb5_42", .criminal, "构成犯罪的"⟩
theorem rule_199caf521fb5_42 (x : Evidence) :
    review check_199caf521fb5_42 x = .criminal ↔ supported check_199caf521fb5_42 x :=
  supported_iff check_199caf521fb5_42 x
example : tests check_199caf521fb5_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f73381b0277d
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_94236d90bf1d_32 : Rule := ⟨"94236d90bf1d_32", .criminal, "构成犯罪的"⟩
theorem rule_94236d90bf1d_32 (x : Evidence) :
    review check_94236d90bf1d_32 x = .criminal ↔ supported check_94236d90bf1d_32 x :=
  supported_iff check_94236d90bf1d_32 x
example : tests check_94236d90bf1d_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eb386d22c9e8_52 : Rule := ⟨"eb386d22c9e8_52", .criminal, "构成犯罪的"⟩
theorem rule_eb386d22c9e8_52 (x : Evidence) :
    review check_eb386d22c9e8_52 x = .criminal ↔ supported check_eb386d22c9e8_52 x :=
  supported_iff check_eb386d22c9e8_52 x
example : tests check_eb386d22c9e8_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_effea198ecce_36 : Rule := ⟨"effea198ecce_36", .criminal, "构成犯罪的"⟩
theorem rule_effea198ecce_36 (x : Evidence) :
    review check_effea198ecce_36 x = .criminal ↔ supported check_effea198ecce_36 x :=
  supported_iff check_effea198ecce_36 x
example : tests check_effea198ecce_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b7e696fad17c_47 : Rule := ⟨"b7e696fad17c_47", .criminal, "构成犯罪的"⟩
theorem rule_b7e696fad17c_47 (x : Evidence) :
    review check_b7e696fad17c_47 x = .criminal ↔ supported check_b7e696fad17c_47 x :=
  supported_iff check_b7e696fad17c_47 x
example : tests check_b7e696fad17c_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_43925676c8d7_41 : Rule := ⟨"43925676c8d7_41", .criminal, "构成犯罪的"⟩
theorem rule_43925676c8d7_41 (x : Evidence) :
    review check_43925676c8d7_41 x = .criminal ↔ supported check_43925676c8d7_41 x :=
  supported_iff check_43925676c8d7_41 x
example : tests check_43925676c8d7_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_43925676c8d7_42 : Rule := ⟨"43925676c8d7_42", .criminal, "构成犯罪的"⟩
theorem rule_43925676c8d7_42 (x : Evidence) :
    review check_43925676c8d7_42 x = .criminal ↔ supported check_43925676c8d7_42 x :=
  supported_iff check_43925676c8d7_42 x
example : tests check_43925676c8d7_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_43925676c8d7_43 : Rule := ⟨"43925676c8d7_43", .criminal, "构成犯罪的"⟩
theorem rule_43925676c8d7_43 (x : Evidence) :
    review check_43925676c8d7_43 x = .criminal ↔ supported check_43925676c8d7_43 x :=
  supported_iff check_43925676c8d7_43 x
example : tests check_43925676c8d7_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_43925676c8d7_44 : Rule := ⟨"43925676c8d7_44", .criminal, "构成犯罪的"⟩
theorem rule_43925676c8d7_44 (x : Evidence) :
    review check_43925676c8d7_44 x = .criminal ↔ supported check_43925676c8d7_44 x :=
  supported_iff check_43925676c8d7_44 x
example : tests check_43925676c8d7_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_510e976a94a3_48 : Rule := ⟨"510e976a94a3_48", .criminal, "构成犯罪的"⟩
theorem rule_510e976a94a3_48 (x : Evidence) :
    review check_510e976a94a3_48 x = .criminal ↔ supported check_510e976a94a3_48 x :=
  supported_iff check_510e976a94a3_48 x
example : tests check_510e976a94a3_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_510e976a94a3_50 : Rule := ⟨"510e976a94a3_50", .criminal, "构成犯罪的"⟩
theorem rule_510e976a94a3_50 (x : Evidence) :
    review check_510e976a94a3_50 x = .criminal ↔ supported check_510e976a94a3_50 x :=
  supported_iff check_510e976a94a3_50 x
example : tests check_510e976a94a3_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5dbd15b1fc65_24 : Rule := ⟨"5dbd15b1fc65_24", .criminal, "构成犯罪的"⟩
theorem rule_5dbd15b1fc65_24 (x : Evidence) :
    review check_5dbd15b1fc65_24 x = .criminal ↔ supported check_5dbd15b1fc65_24 x :=
  supported_iff check_5dbd15b1fc65_24 x
example : tests check_5dbd15b1fc65_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c9db5460
原文节选
第十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_26cb8dfb4534_17 : Rule := ⟨"26cb8dfb4534_17", .judicial, "构成犯罪的"⟩
theorem rule_26cb8dfb4534_17 (x : Evidence) :
    review check_26cb8dfb4534_17 x = .judicial ↔ supported check_26cb8dfb4534_17 x :=
  supported_iff check_26cb8dfb4534_17 x
example : tests check_26cb8dfb4534_17 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4b91f803c4ce_65 : Rule := ⟨"4b91f803c4ce_65", .criminal, "构成犯罪的"⟩
theorem rule_4b91f803c4ce_65 (x : Evidence) :
    review check_4b91f803c4ce_65 x = .criminal ↔ supported check_4b91f803c4ce_65 x :=
  supported_iff check_4b91f803c4ce_65 x
example : tests check_4b91f803c4ce_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9dc624140249_38 : Rule := ⟨"9dc624140249_38", .criminal, "构成犯罪的"⟩
theorem rule_9dc624140249_38 (x : Evidence) :
    review check_9dc624140249_38 x = .criminal ↔ supported check_9dc624140249_38 x :=
  supported_iff check_9dc624140249_38 x
example : tests check_9dc624140249_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3d89f5a2f877_62 : Rule := ⟨"3d89f5a2f877_62", .criminal, "构成犯罪的"⟩
theorem rule_3d89f5a2f877_62 (x : Evidence) :
    review check_3d89f5a2f877_62 x = .criminal ↔ supported check_3d89f5a2f877_62 x :=
  supported_iff check_3d89f5a2f877_62 x
example : tests check_3d89f5a2f877_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4a2b9f1a077d_46 : Rule := ⟨"4a2b9f1a077d_46", .criminal, "构成犯罪的"⟩
theorem rule_4a2b9f1a077d_46 (x : Evidence) :
    review check_4a2b9f1a077d_46 x = .criminal ↔ supported check_4a2b9f1a077d_46 x :=
  supported_iff check_4a2b9f1a077d_46 x
example : tests check_4a2b9f1a077d_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_da4d6a09815e_44 : Rule := ⟨"da4d6a09815e_44", .criminal, "构成犯罪的"⟩
theorem rule_da4d6a09815e_44 (x : Evidence) :
    review check_da4d6a09815e_44 x = .criminal ↔ supported check_da4d6a09815e_44 x :=
  supported_iff check_da4d6a09815e_44 x
example : tests check_da4d6a09815e_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_da4d6a09815e_45 : Rule := ⟨"da4d6a09815e_45", .criminal, "构成犯罪的"⟩
theorem rule_da4d6a09815e_45 (x : Evidence) :
    review check_da4d6a09815e_45 x = .criminal ↔ supported check_da4d6a09815e_45 x :=
  supported_iff check_da4d6a09815e_45 x
example : tests check_da4d6a09815e_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf592ff24d07
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4a8782d81a4a_18 : Rule := ⟨"4a8782d81a4a_18", .criminal, "构成犯罪的"⟩
theorem rule_4a8782d81a4a_18 (x : Evidence) :
    review check_4a8782d81a4a_18 x = .criminal ↔ supported check_4a8782d81a4a_18 x :=
  supported_iff check_4a8782d81a4a_18 x
example : tests check_4a8782d81a4a_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_74e2876335f4_53 : Rule := ⟨"74e2876335f4_53", .criminal, "构成犯罪的"⟩
theorem rule_74e2876335f4_53 (x : Evidence) :
    review check_74e2876335f4_53 x = .criminal ↔ supported check_74e2876335f4_53 x :=
  supported_iff check_74e2876335f4_53 x
example : tests check_74e2876335f4_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e3e16226b9ab_57 : Rule := ⟨"e3e16226b9ab_57", .criminal, "构成犯罪的"⟩
theorem rule_e3e16226b9ab_57 (x : Evidence) :
    review check_e3e16226b9ab_57 x = .criminal ↔ supported check_e3e16226b9ab_57 x :=
  supported_iff check_e3e16226b9ab_57 x
example : tests check_e3e16226b9ab_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e3e16226b9ab_58 : Rule := ⟨"e3e16226b9ab_58", .criminal, "构成犯罪的"⟩
theorem rule_e3e16226b9ab_58 (x : Evidence) :
    review check_e3e16226b9ab_58 x = .criminal ↔ supported check_e3e16226b9ab_58 x :=
  supported_iff check_e3e16226b9ab_58 x
example : tests check_e3e16226b9ab_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e3e16226b9ab_59 : Rule := ⟨"e3e16226b9ab_59", .criminal, "构成犯罪的"⟩
theorem rule_e3e16226b9ab_59 (x : Evidence) :
    review check_e3e16226b9ab_59 x = .criminal ↔ supported check_e3e16226b9ab_59 x :=
  supported_iff check_e3e16226b9ab_59 x
example : tests check_e3e16226b9ab_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e3e16226b9ab_61 : Rule := ⟨"e3e16226b9ab_61", .criminal, "构成犯罪的"⟩
theorem rule_e3e16226b9ab_61 (x : Evidence) :
    review check_e3e16226b9ab_61 x = .criminal ↔ supported check_e3e16226b9ab_61 x :=
  supported_iff check_e3e16226b9ab_61 x
example : tests check_e3e16226b9ab_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eee2441a15a0_41 : Rule := ⟨"eee2441a15a0_41", .criminal, "构成犯罪的"⟩
theorem rule_eee2441a15a0_41 (x : Evidence) :
    review check_eee2441a15a0_41 x = .criminal ↔ supported check_eee2441a15a0_41 x :=
  supported_iff check_eee2441a15a0_41 x
example : tests check_eee2441a15a0_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
