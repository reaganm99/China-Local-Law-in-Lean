import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
原文节选
第二十二条（节选）　违反本条例规定，餐饮服务经营者未主动对消费者进行防止餐饮浪费提示提醒的，由市场监督管理部门责令改正，
责令事项核对
-/
def check_30883d445a01_22 : Rule := ⟨"违反本条例规定，餐饮服务经营者未主动对消费者进行防止餐饮浪费提示提醒的", "市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_30883d445a01_22 (e : Evidence) :
    review check_30883d445a01_22 e = .matched ↔ matched check_30883d445a01_22 e :=
  matched_iff check_30883d445a01_22 e
example : tests check_30883d445a01_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
原文节选
第二十四条（节选）　违反本条例规定，设有食堂的单位未制定或者未实施防止餐饮浪费措施的，由市、县(市)区人民政府指定的部门责令改正，
责令事项核对
-/
def check_30883d445a01_24 : Rule := ⟨"违反本条例规定，设有食堂的单位未制定或者未实施防止餐饮浪费措施的", "市、县(市)区人民政府指定的部门", "", .unmarked, "改正"⟩
theorem rule_30883d445a01_24 (e : Evidence) :
    review check_30883d445a01_24 e = .matched ↔ matched check_30883d445a01_24 e :=
  matched_iff check_30883d445a01_24 e
example : tests check_30883d445a01_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第七十九条（节选）　建设单位或者个人在乡、村庄规划区内未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由乡（镇）人民政府责令停止建设，
责令事项核对
-/
def check_5152916e18a2_79 : Rule := ⟨"建设单位或者个人在乡、村庄规划区内未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的", "乡（镇）人民政府", "", .unmarked, "停止建设"⟩
theorem rule_5152916e18a2_79 (e : Evidence) :
    review check_5152916e18a2_79 e = .matched ↔ matched check_5152916e18a2_79 e :=
  matched_iff check_5152916e18a2_79 e
example : tests check_5152916e18a2_79 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第五十四条（节选）　违反本条例规定，建设单位未对新建建筑配套供热设施进行验收或者验收不合格交付使用的，由城市供热主管部门责令限期改正，
限期指令核对
-/
def check_50454684dd2d_54 : Rule := ⟨"违反本条例规定，建设单位未对新建建筑配套供热设施进行验收或者验收不合格交付使用的", "城市供热主管部门", "", .deadline, "改正"⟩
theorem rule_50454684dd2d_54 (e : Evidence) :
    review check_50454684dd2d_54 e = .matched ↔ matched check_50454684dd2d_54 e :=
  matched_iff check_50454684dd2d_54 e
example : tests check_50454684dd2d_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第四十五条（节选）　违反本条例第十八条规定，房地产开发企业未取得商品房预售许可证明进行商品房预售的，由市、县（市）、九台区住房保障和房屋管理部门责令停止违法行为，
责令事项核对
-/
def check_264a0976f5e9_45 : Rule := ⟨"违反本条例第十八条规定，房地产开发企业未取得商品房预售许可证明进行商品房预售的", "市、县（市）、九台区住房保障和房屋管理部门", "", .unmarked, "停止违法行为"⟩
theorem rule_264a0976f5e9_45 (e : Evidence) :
    review check_264a0976f5e9_45 e = .matched ↔ matched check_264a0976f5e9_45 e :=
  matched_iff check_264a0976f5e9_45 e
example : tests check_264a0976f5e9_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第四十二条（节选）　违反本条例第三十条第二款规定的，由园林绿化、水利、林业等主管部门责令恢复原状，
责令事项核对
-/
def check_6bf7c35e6774_42 : Rule := ⟨"违反本条例第三十条第二款规定的", "园林绿化、水利、林业等主管部门", "", .unmarked, "恢复原状"⟩
theorem rule_6bf7c35e6774_42 (e : Evidence) :
    review check_6bf7c35e6774_42 e = .matched ↔ matched check_6bf7c35e6774_42 e :=
  matched_iff check_6bf7c35e6774_42 e
example : tests check_6bf7c35e6774_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第四十二条（节选）　违反本条例第十五条、第十六条第一款规定，设立幼儿园不具备相应条件或者擅自设立幼儿园的，由县（市）区教育主管部门责令限期改正；
限期指令核对
-/
def check_d9106782bc39_42 : Rule := ⟨"违反本条例第十五条、第十六条第一款规定，设立幼儿园不具备相应条件或者擅自设立幼儿园的", "县（市）区教育主管部门", "", .deadline, "改正"⟩
theorem rule_d9106782bc39_42 (e : Evidence) :
    review check_d9106782bc39_42 e = .matched ↔ matched check_d9106782bc39_42 e :=
  matched_iff check_d9106782bc39_42 e
example : tests check_d9106782bc39_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第五十三条（节选）　违反本条例规定，利用巡游出租汽车设置广告不符合法律、法规规定和服务规范的，由交通运输主管部门责令限期改正；
限期指令核对
-/
def check_b03e8c085231_53 : Rule := ⟨"违反本条例规定，利用巡游出租汽车设置广告不符合法律、法规规定和服务规范的", "交通运输主管部门", "", .deadline, "改正"⟩
theorem rule_b03e8c085231_53 (e : Evidence) :
    review check_b03e8c085231_53 e = .matched ↔ matched check_b03e8c085231_53 e :=
  matched_iff check_b03e8c085231_53 e
example : tests check_b03e8c085231_53 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第五十四条（节选）　违反本条例规定，出租汽车经营者和出租汽车驾驶员已经不具备许可条件的，由交通运输主管部门责令限期改正；
限期指令核对
-/
def check_b03e8c085231_54 : Rule := ⟨"违反本条例规定，出租汽车经营者和出租汽车驾驶员已经不具备许可条件的", "交通运输主管部门", "", .deadline, "改正"⟩
theorem rule_b03e8c085231_54 (e : Evidence) :
    review check_b03e8c085231_54 e = .matched ↔ matched check_b03e8c085231_54 e :=
  matched_iff check_b03e8c085231_54 e
example : tests check_b03e8c085231_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第六十七条（节选）　违反本条例规定，擅自交付使用未经验收或者验收不合格的城市道路的，由市政设施主管部门责令限期改正，
限期指令核对
-/
def check_232aed0c9b24_67 : Rule := ⟨"违反本条例规定，擅自交付使用未经验收或者验收不合格的城市道路的", "市政设施主管部门", "", .deadline, "改正"⟩
theorem rule_232aed0c9b24_67 (e : Evidence) :
    review check_232aed0c9b24_67 e = .matched ↔ matched check_232aed0c9b24_67 e :=
  matched_iff check_232aed0c9b24_67 e
example : tests check_232aed0c9b24_67 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第六十八条（节选）　违反本条例规定，城市地下管线设施产权单位或者管理单位未在检查井、阀门井等井具的箱盖和内壁标有表明其使用性质的明显标识和产权人名称的，由市政设施主管部门责令限期改正；
限期指令核对
-/
def check_232aed0c9b24_68 : Rule := ⟨"违反本条例规定，城市地下管线设施产权单位或者管理单位未在检查井、阀门井等井具的箱盖和内壁标有表明其使用性质的明显标识和产权人名称的", "市政设施主管部门", "", .deadline, "改正"⟩
theorem rule_232aed0c9b24_68 (e : Evidence) :
    review check_232aed0c9b24_68 e = .matched ↔ matched check_232aed0c9b24_68 e :=
  matched_iff check_232aed0c9b24_68 e
example : tests check_232aed0c9b24_68 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
原文节选
第二十条（节选）　违反本条例第十二条第一款规定，预拌混凝土、预拌砂浆和水泥制品生产企业使用袋装水泥的，由散装水泥主管部门责令限期改正，
限期指令核对
-/
def check_5123af847c24_20 : Rule := ⟨"违反本条例第十二条第一款规定，预拌混凝土、预拌砂浆和水泥制品生产企业使用袋装水泥的", "散装水泥主管部门", "", .deadline, "改正"⟩
theorem rule_5123af847c24_20 (e : Evidence) :
    review check_5123af847c24_20 e = .matched ↔ matched check_5123af847c24_20 e :=
  matched_iff check_5123af847c24_20 e
example : tests check_5123af847c24_20 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
原文节选
第二十一条（节选）　违反本条例第十二条第二款、第三款规定，未按规定比例使用散装水泥的，由散装水泥主管部门责令限期改正，
限期指令核对
-/
def check_5123af847c24_21 : Rule := ⟨"违反本条例第十二条第二款、第三款规定，未按规定比例使用散装水泥的", "散装水泥主管部门", "", .deadline, "改正"⟩
theorem rule_5123af847c24_21 (e : Evidence) :
    review check_5123af847c24_21 e = .matched ↔ matched check_5123af847c24_21 e :=
  matched_iff check_5123af847c24_21 e
example : tests check_5123af847c24_21 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
原文节选
第二十二条（节选）　违反本条例第十三条规定，有关单位未按照规定报送有关资料及统计报表的，由散装水泥主管部门责令限期改正；
限期指令核对
-/
def check_5123af847c24_22 : Rule := ⟨"违反本条例第十三条规定，有关单位未按照规定报送有关资料及统计报表的", "散装水泥主管部门", "", .deadline, "改正"⟩
theorem rule_5123af847c24_22 (e : Evidence) :
    review check_5123af847c24_22 e = .matched ↔ matched check_5123af847c24_22 e :=
  matched_iff check_5123af847c24_22 e
example : tests check_5123af847c24_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
原文节选
第二十三条（节选）　违反本条例第十四条、第十五条规定，在施工现场搅拌混凝土的，由散装水泥主管部门责令改正，
责令事项核对
-/
def check_5123af847c24_23 : Rule := ⟨"违反本条例第十四条、第十五条规定，在施工现场搅拌混凝土的", "散装水泥主管部门", "", .unmarked, "改正"⟩
theorem rule_5123af847c24_23 (e : Evidence) :
    review check_5123af847c24_23 e = .matched ↔ matched check_5123af847c24_23 e :=
  matched_iff check_5123af847c24_23 e
example : tests check_5123af847c24_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第四十九条（节选）　违反本条例第二十六条规定的，由林业行政主管部门责令停止违法行为，
责令事项核对
-/
def check_08b28a7c83e7_49 : Rule := ⟨"违反本条例第二十六条规定的", "林业行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_08b28a7c83e7_49 (e : Evidence) :
    review check_08b28a7c83e7_49 e = .matched ↔ matched check_08b28a7c83e7_49 e :=
  matched_iff check_08b28a7c83e7_49 e
example : tests check_08b28a7c83e7_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第三十五条（节选）　违反本条例第九条第二款规定的，由水行政主管部门责令限期改正，
限期指令核对
-/
def check_16ca5008cc00_35 : Rule := ⟨"违反本条例第九条第二款规定的", "水行政主管部门", "", .deadline, "改正"⟩
theorem rule_16ca5008cc00_35 (e : Evidence) :
    review check_16ca5008cc00_35 e = .matched ↔ matched check_16ca5008cc00_35 e :=
  matched_iff check_16ca5008cc00_35 e
example : tests check_16ca5008cc00_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第三十六条（节选）　违反本条例第十四条的，由水行政主管部门责令停止违法行为，
责令事项核对
-/
def check_16ca5008cc00_36 : Rule := ⟨"违反本条例第十四条的", "水行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_16ca5008cc00_36 (e : Evidence) :
    review check_16ca5008cc00_36 e = .matched ↔ matched check_16ca5008cc00_36 e :=
  matched_iff check_16ca5008cc00_36 e
example : tests check_16ca5008cc00_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第五十条（节选）　违反本条例第二十三条第一款、第二款规定，单位和个人未按照规定的时间、地点和分类投放的规定投放生活垃圾，随意抛弃、倾倒、堆放生活垃圾的，由市、县（市）区城市管理主管部门责令改正；
责令事项核对
-/
def check_37a5d2476fb6_50 : Rule := ⟨"违反本条例第二十三条第一款、第二款规定，单位和个人未按照规定的时间、地点和分类投放的规定投放生活垃圾，随意抛弃、倾倒、堆放生活垃圾的", "市、县（市）区城市管理主管部门", "", .unmarked, "改正"⟩
theorem rule_37a5d2476fb6_50 (e : Evidence) :
    review check_37a5d2476fb6_50 e = .matched ↔ matched check_37a5d2476fb6_50 e :=
  matched_iff check_37a5d2476fb6_50 e
example : tests check_37a5d2476fb6_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第三十九条（节选）　违反本条例规定，医疗机构因就诊者为精神障碍患者，推诿或者拒绝诊断、治疗就诊者其他疾病的，由卫生计生部门责令改正，
责令事项核对
-/
def check_8107e6000256_39 : Rule := ⟨"违反本条例规定，医疗机构因就诊者为精神障碍患者，推诿或者拒绝诊断、治疗就诊者其他疾病的", "卫生计生部门", "", .unmarked, "改正"⟩
theorem rule_8107e6000256_39 (e : Evidence) :
    review check_8107e6000256_39 e = .matched ↔ matched check_8107e6000256_39 e :=
  matched_iff check_8107e6000256_39 e
example : tests check_8107e6000256_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第五十四条（节选）　违反本条例规定，不履行优待老年人义务的，由有关部门责令改正；
责令事项核对
-/
def check_9463d9cc8fa7_54 : Rule := ⟨"违反本条例规定，不履行优待老年人义务的", "有关部门", "", .unmarked, "改正"⟩
theorem rule_9463d9cc8fa7_54 (e : Evidence) :
    review check_9463d9cc8fa7_54 e = .matched ↔ matched check_9463d9cc8fa7_54 e :=
  matched_iff check_9463d9cc8fa7_54 e
example : tests check_9463d9cc8fa7_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文节选
第二十三条（节选）　违反本条例第十五条规定，生产、销售国家明令淘汰的用能产品的，由质量技术监督部门责令停止违法行为，
责令事项核对
-/
def check_a3affde58831_23 : Rule := ⟨"违反本条例第十五条规定，生产、销售国家明令淘汰的用能产品的", "质量技术监督部门", "", .unmarked, "停止违法行为"⟩
theorem rule_a3affde58831_23 (e : Evidence) :
    review check_a3affde58831_23 e = .matched ↔ matched check_a3affde58831_23 e :=
  matched_iff check_a3affde58831_23 e
example : tests check_a3affde58831_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第三十条（节选）　违反本条例第十二条第一款规定，建设单位未按照国家规定的标准设置信报箱的，由市邮政管理部门责令限期改正；
限期指令核对
-/
def check_ecc38452e79c_30 : Rule := ⟨"违反本条例第十二条第一款规定，建设单位未按照国家规定的标准设置信报箱的", "市邮政管理部门", "", .deadline, "改正"⟩
theorem rule_ecc38452e79c_30 (e : Evidence) :
    review check_ecc38452e79c_30 e = .matched ↔ matched check_ecc38452e79c_30 e :=
  matched_iff check_ecc38452e79c_30 e
example : tests check_ecc38452e79c_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
