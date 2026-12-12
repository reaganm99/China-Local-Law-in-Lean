import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第四十条（节选）　违反本条例规定，建设单位配建的中小学校、幼儿园未按照建设工程规划许可证的规定进行建设的，由规划行政部门责令停止建设；
责令事项核对
-/
def check_664e89766914_40 : Rule := ⟨"违反本条例规定，建设单位配建的中小学校、幼儿园未按照建设工程规划许可证的规定进行建设的", "规划行政部门", "", .unmarked, "停止建设"⟩
theorem rule_664e89766914_40 (e : Evidence) :
    review check_664e89766914_40 e = .matched ↔ matched check_664e89766914_40 e :=
  matched_iff check_664e89766914_40 e
example : tests check_664e89766914_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第五十七条（节选）　违反本条例规定，未对犬只进行免疫的，由农业农村部门责令改正；
责令事项核对
-/
def check_8d9d6755b5dc_57 : Rule := ⟨"违反本条例规定，未对犬只进行免疫的", "农业农村部门", "", .unmarked, "改正"⟩
theorem rule_8d9d6755b5dc_57 (e : Evidence) :
    review check_8d9d6755b5dc_57 e = .matched ↔ matched check_8d9d6755b5dc_57 e :=
  matched_iff check_8d9d6755b5dc_57 e
example : tests check_8d9d6755b5dc_57 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第三十六条（节选）　违反本条例规定，在本市城市规划区域内生产、销售或者使用粘土砖的，由市、县（市）新型墙体材料行政主管部门责令限期改正；
限期指令核对
-/
def check_fa05841297a5_36 : Rule := ⟨"违反本条例规定，在本市城市规划区域内生产、销售或者使用粘土砖的", "市、县（市）新型墙体材料行政主管部门", "", .deadline, "改正"⟩
theorem rule_fa05841297a5_36 (e : Evidence) :
    review check_fa05841297a5_36 e = .matched ↔ matched check_fa05841297a5_36 e :=
  matched_iff check_fa05841297a5_36 e
example : tests check_fa05841297a5_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《太原市商业网点管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
原文节选
第十七条（节选）　违反本办法第六条第二款，不按商业网点发展规划新建、改建、扩建商业网点的，由市、县（市、区）人民政府的城乡规划主管部门责令停止建设，
责令事项核对
-/
def check_8a78364c442b_17 : Rule := ⟨"违反本办法第六条第二款，不按商业网点发展规划新建、改建、扩建商业网点的", "市、县（市、区）人民政府的城乡规划主管部门", "", .unmarked, "停止建设"⟩
theorem rule_8a78364c442b_17 (e : Evidence) :
    review check_8a78364c442b_17 e = .matched ↔ matched check_8a78364c442b_17 e :=
  matched_iff check_8a78364c442b_17 e
example : tests check_8a78364c442b_17 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第四十二条（节选）　违反本条例第十四条规定，在热网管道周围种植树木、堆放物料等行为，影响热网管道安全的，由供热行政主管部门责令改正；
责令事项核对
-/
def check_0d7fe684ef23_42 : Rule := ⟨"违反本条例第十四条规定，在热网管道周围种植树木、堆放物料等行为，影响热网管道安全的", "供热行政主管部门", "", .unmarked, "改正"⟩
theorem rule_0d7fe684ef23_42 (e : Evidence) :
    review check_0d7fe684ef23_42 e = .matched ↔ matched check_0d7fe684ef23_42 e :=
  matched_iff check_0d7fe684ef23_42 e
example : tests check_0d7fe684ef23_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第六十四条（节选）　违反本条例规定，地下管网工程覆土前，建设单位未按照规定要求进行跟踪测量的，由市规划主管部门责令限期改正，
限期指令核对
-/
def check_95e8e9156565_64 : Rule := ⟨"违反本条例规定，地下管网工程覆土前，建设单位未按照规定要求进行跟踪测量的", "市规划主管部门", "", .deadline, "改正"⟩
theorem rule_95e8e9156565_64 (e : Evidence) :
    review check_95e8e9156565_64 e = .matched ↔ matched check_95e8e9156565_64 e :=
  matched_iff check_95e8e9156565_64 e
example : tests check_95e8e9156565_64 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第六十五条（节选）　违反本条例规定，地下管线建设单位未取得施工许可证擅自施工的，由市建设主管部门责令停止施工，
责令事项核对
-/
def check_95e8e9156565_65 : Rule := ⟨"违反本条例规定，地下管线建设单位未取得施工许可证擅自施工的", "市建设主管部门", "", .unmarked, "停止施工"⟩
theorem rule_95e8e9156565_65 (e : Evidence) :
    review check_95e8e9156565_65 e = .matched ↔ matched check_95e8e9156565_65 e :=
  matched_iff check_95e8e9156565_65 e
example : tests check_95e8e9156565_65 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第六十六条（节选）　违反本条例规定，地下管线建设单位未向设计、施工单位提供地下管线现状资料的，由市建设主管部门责令限期改正；
限期指令核对
-/
def check_95e8e9156565_66 : Rule := ⟨"违反本条例规定，地下管线建设单位未向设计、施工单位提供地下管线现状资料的", "市建设主管部门", "", .deadline, "改正"⟩
theorem rule_95e8e9156565_66 (e : Evidence) :
    review check_95e8e9156565_66 e = .matched ↔ matched check_95e8e9156565_66 e :=
  matched_iff check_95e8e9156565_66 e
example : tests check_95e8e9156565_66 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第六十七条（节选）　违反本条例规定，地下管线建设单位未组织竣工验收擅自交付使用的，由市建设主管部门责令改正，
责令事项核对
-/
def check_95e8e9156565_67 : Rule := ⟨"违反本条例规定，地下管线建设单位未组织竣工验收擅自交付使用的", "市建设主管部门", "", .unmarked, "改正"⟩
theorem rule_95e8e9156565_67 (e : Evidence) :
    review check_95e8e9156565_67 e = .matched ↔ matched check_95e8e9156565_67 e :=
  matched_iff check_95e8e9156565_67 e
example : tests check_95e8e9156565_67 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第六十九条（节选）　违反本条例规定，有危及地下管网安全行为的，由市城市管理主管部门责令限期改正；
限期指令核对
-/
def check_95e8e9156565_69 : Rule := ⟨"违反本条例规定，有危及地下管网安全行为的", "市城市管理主管部门", "", .deadline, "改正"⟩
theorem rule_95e8e9156565_69 (e : Evidence) :
    review check_95e8e9156565_69 e = .matched ↔ matched check_95e8e9156565_69 e :=
  matched_iff check_95e8e9156565_69 e
example : tests check_95e8e9156565_69 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第五十一条（节选）　违反本条例第十七条规定，销售商品房不公示相应证件的，由房产管理部门责令限期改正；
限期指令核对
-/
def check_e25811167d23_51 : Rule := ⟨"违反本条例第十七条规定，销售商品房不公示相应证件的", "房产管理部门", "", .deadline, "改正"⟩
theorem rule_e25811167d23_51 (e : Evidence) :
    review check_e25811167d23_51 e = .matched ↔ matched check_e25811167d23_51 e :=
  matched_iff check_e25811167d23_51 e
example : tests check_e25811167d23_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第四十四条（节选）　违反本条例规定，排水户排放污水的水质不符合排水许可要求的，由市城市排水主管部门责令限期改正；
限期指令核对
-/
def check_67c417e9b154_44 : Rule := ⟨"违反本条例规定，排水户排放污水的水质不符合排水许可要求的", "市城市排水主管部门", "", .deadline, "改正"⟩
theorem rule_67c417e9b154_44 (e : Evidence) :
    review check_67c417e9b154_44 e = .matched ↔ matched check_67c417e9b154_44 e :=
  matched_iff check_67c417e9b154_44 e
example : tests check_67c417e9b154_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第四十七条（节选）　违反本条例规定，建设单位未按照要求公示绿地平面图的，由市、县（市）人民政府城市绿化主管部门责令限期改正；
限期指令核对
-/
def check_c2ddfae5d921_47 : Rule := ⟨"违反本条例规定，建设单位未按照要求公示绿地平面图的", "市、县（市）人民政府城市绿化主管部门", "", .deadline, "改正"⟩
theorem rule_c2ddfae5d921_47 (e : Evidence) :
    review check_c2ddfae5d921_47 e = .matched ↔ matched check_c2ddfae5d921_47 e :=
  matched_iff check_c2ddfae5d921_47 e
example : tests check_c2ddfae5d921_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文节选
第二十四条（节选）　违反本条例第十条规定，损害林木或者破坏林木生长环境的，由林业行政主管部门责令停止违法行为，
责令事项核对
-/
def check_66330a78c297_24 : Rule := ⟨"违反本条例第十条规定，损害林木或者破坏林木生长环境的", "林业行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_66330a78c297_24 (e : Evidence) :
    review check_66330a78c297_24 e = .matched ↔ matched check_66330a78c297_24 e :=
  matched_iff check_66330a78c297_24 e
example : tests check_66330a78c297_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文节选
第二十五条（节选）　违反本条例第十七条规定，擅自移动或者毁坏天然林保护标志的，由林业行政主管部门责令限期恢复原状；
限期指令核对
-/
def check_66330a78c297_25 : Rule := ⟨"违反本条例第十七条规定，擅自移动或者毁坏天然林保护标志的", "林业行政主管部门", "", .deadline, "恢复原状"⟩
theorem rule_66330a78c297_25 (e : Evidence) :
    review check_66330a78c297_25 e = .matched ↔ matched check_66330a78c297_25 e :=
  matched_iff check_66330a78c297_25 e
example : tests check_66330a78c297_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第三十六条（节选）　违反本条例规定，未经批准擅自举办学前教育机构的，由县级以上人民政府教育行政部门责令限期改正，
限期指令核对
-/
def check_b700a3725558_36 : Rule := ⟨"违反本条例规定，未经批准擅自举办学前教育机构的", "县级以上人民政府教育行政部门", "", .deadline, "改正"⟩
theorem rule_b700a3725558_36 (e : Evidence) :
    review check_b700a3725558_36 e = .matched ↔ matched check_b700a3725558_36 e :=
  matched_iff check_b700a3725558_36 e
example : tests check_b700a3725558_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《太原市崛山围山景区建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9
原文节选
第二十六条（节选）　违反本办法规定，对景区的景物、林木、植被、山体、地貌和生态环境造成破坏的，由有关部门责令停止违法行为，
责令事项核对
-/
def check_bf479d4cf2c6_26 : Rule := ⟨"违反本办法规定，对景区的景物、林木、植被、山体、地貌和生态环境造成破坏的", "有关部门", "", .unmarked, "停止违法行为"⟩
theorem rule_bf479d4cf2c6_26 (e : Evidence) :
    review check_bf479d4cf2c6_26 e = .matched ↔ matched check_bf479d4cf2c6_26 e :=
  matched_iff check_bf479d4cf2c6_26 e
example : tests check_bf479d4cf2c6_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《太原市崛山围山景区建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9
原文节选
第二十八条（节选）　违反本办法规定，在景区内进行开荒、修坟立碑等破坏景观、植被和地形地貌的，由有关部门责令停止违法行为，
责令事项核对
-/
def check_bf479d4cf2c6_28 : Rule := ⟨"违反本办法规定，在景区内进行开荒、修坟立碑等破坏景观、植被和地形地貌的", "有关部门", "", .unmarked, "停止违法行为"⟩
theorem rule_bf479d4cf2c6_28 (e : Evidence) :
    review check_bf479d4cf2c6_28 e = .matched ↔ matched check_bf479d4cf2c6_28 e :=
  matched_iff check_bf479d4cf2c6_28 e
example : tests check_bf479d4cf2c6_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第五十九条（节选）　开发建设单位不履行保修义务的，由住建部门责令限期改正，
限期指令核对
-/
def check_a9475638fdb3_59 : Rule := ⟨"开发建设单位不履行保修义务的", "住建部门", "", .deadline, "改正"⟩
theorem rule_a9475638fdb3_59 (e : Evidence) :
    review check_a9475638fdb3_59 e = .matched ↔ matched check_a9475638fdb3_59 e :=
  matched_iff check_a9475638fdb3_59 e
example : tests check_a9475638fdb3_59 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
