import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第三十四条（节选）　文物保护单位和文物收藏单位违反本实施办法规定，未在规定期限内将文物拍摄情况向文物行政主管部门报告的，由文物行政主管部门责令限期改正；
限期指令核对
-/
def check_3c5f79f45f1b_34 : Rule := ⟨"文物保护单位和文物收藏单位违反本实施办法规定，未在规定期限内将文物拍摄情况向文物行政主管部门报告的", "文物行政主管部门", "", .deadline, "改正"⟩
theorem rule_3c5f79f45f1b_34 (e : Evidence) :
    review check_3c5f79f45f1b_34 e = .matched ↔ matched check_3c5f79f45f1b_34 e :=
  matched_iff check_3c5f79f45f1b_34 e
example : tests check_3c5f79f45f1b_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第三十八条（节选）　乡、民族乡、镇的人民政府违反本实施办法第四条规定，或者村民委员会违反本实施办法第五条规定的，由县级人民政府责令改正，
责令事项核对
-/
def check_e485c6895669_38 : Rule := ⟨"乡、民族乡、镇的人民政府违反本实施办法第四条规定，或者村民委员会违反本实施办法第五条规定的", "县级人民政府", "", .unmarked, "改正"⟩
theorem rule_e485c6895669_38 (e : Evidence) :
    review check_e485c6895669_38 e = .matched ↔ matched check_e485c6895669_38 e :=
  matched_iff check_e485c6895669_38 e
example : tests check_e485c6895669_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第三十六条（节选）　违反本实施办法第十七条规定，未采取水土保持措施的，由所在地县级以上地方人民政府水行政主管部门责令限期改正，
限期指令核对
-/
def check_6442fbee8fb4_36 : Rule := ⟨"违反本实施办法第十七条规定，未采取水土保持措施的", "所在地县级以上地方人民政府水行政主管部门", "", .deadline, "改正"⟩
theorem rule_6442fbee8fb4_36 (e : Evidence) :
    review check_6442fbee8fb4_36 e = .matched ↔ matched check_6442fbee8fb4_36 e :=
  matched_iff check_6442fbee8fb4_36 e
example : tests check_6442fbee8fb4_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第三十七条（节选）　违反本实施办法第十九条规定，开垦荒坡地没有采取水土保持措施的，由所在地县级人民政府水行政主管部门责令限期改正，
限期指令核对
-/
def check_6442fbee8fb4_37 : Rule := ⟨"违反本实施办法第十九条规定，开垦荒坡地没有采取水土保持措施的", "所在地县级人民政府水行政主管部门", "", .deadline, "改正"⟩
theorem rule_6442fbee8fb4_37 (e : Evidence) :
    review check_6442fbee8fb4_37 e = .matched ↔ matched check_6442fbee8fb4_37 e :=
  matched_iff check_6442fbee8fb4_37 e
example : tests check_6442fbee8fb4_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第七十六条（节选）　公用企事业单位、中介服务机构、行业协会商会违反本条例相关规定，损害营商环境的，由有关部门责令改正，
责令事项核对
-/
def check_09cb5b8524e2_76 : Rule := ⟨"公用企事业单位、中介服务机构、行业协会商会违反本条例相关规定，损害营商环境的", "有关部门", "", .unmarked, "改正"⟩
theorem rule_09cb5b8524e2_76 (e : Evidence) :
    review check_09cb5b8524e2_76 e = .matched ↔ matched check_09cb5b8524e2_76 e :=
  matched_iff check_09cb5b8524e2_76 e
example : tests check_09cb5b8524e2_76 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第六十二条（节选）　地方各级人民政府及有关部门违反本条例规定的，由其上级机关责令限期改正；
限期指令核对
-/
def check_82476df2b9e5_62 : Rule := ⟨"地方各级人民政府及有关部门违反本条例规定的", "其上级机关", "", .deadline, "改正"⟩
theorem rule_82476df2b9e5_62 (e : Evidence) :
    review check_82476df2b9e5_62 e = .matched ↔ matched check_82476df2b9e5_62 e :=
  matched_iff check_82476df2b9e5_62 e
example : tests check_82476df2b9e5_62 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第六十四条（节选）　公共文化设施管理单位违反本条例第十七条、第十八条规定的，由其主管部门责令限期改正；
限期指令核对
-/
def check_82476df2b9e5_64 : Rule := ⟨"公共文化设施管理单位违反本条例第十七条、第十八条规定的", "其主管部门", "", .deadline, "改正"⟩
theorem rule_82476df2b9e5_64 (e : Evidence) :
    review check_82476df2b9e5_64 e = .matched ↔ matched check_82476df2b9e5_64 e :=
  matched_iff check_82476df2b9e5_64 e
example : tests check_82476df2b9e5_64 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第五十六条（节选）　违反本条例第三十三条第二款规定，擅自变更扶贫开发项目的，由县级人民政府扶贫开发项目管理部门责令改正；
责令事项核对
-/
def check_e3cbfb10407a_56 : Rule := ⟨"违反本条例第三十三条第二款规定，擅自变更扶贫开发项目的", "县级人民政府扶贫开发项目管理部门", "", .unmarked, "改正"⟩
theorem rule_e3cbfb10407a_56 (e : Evidence) :
    review check_e3cbfb10407a_56 e = .matched ↔ matched check_e3cbfb10407a_56 e :=
  matched_iff check_e3cbfb10407a_56 e
example : tests check_e3cbfb10407a_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第二十二条（节选）　受赠人或者项目使用单位不按规定自查，不按规定期限向县级以上地方人民政府侨务行政主管部门书面报告捐赠财产的使用、管理情况同时通报捐赠人的，由县级以上地方人民政府侨务行政主管部门责令限期改正，
限期指令核对
-/
def check_98f9dab39c31_22 : Rule := ⟨"受赠人或者项目使用单位不按规定自查，不按规定期限向县级以上地方人民政府侨务行政主管部门书面报告捐赠财产的使用、管理情况同时通报捐赠人的", "县级以上地方人民政府侨务行政主管部门", "", .deadline, "改正"⟩
theorem rule_98f9dab39c31_22 (e : Evidence) :
    review check_98f9dab39c31_22 e = .matched ↔ matched check_98f9dab39c31_22 e :=
  matched_iff check_98f9dab39c31_22 e
example : tests check_98f9dab39c31_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第二十三条（节选）　受赠人或者项目使用单位未征得捐赠人的许可，擅自改变捐赠财产的性质、用途的，由县级以上地方人民政府有关部门责令改正，
责令事项核对
-/
def check_98f9dab39c31_23 : Rule := ⟨"受赠人或者项目使用单位未征得捐赠人的许可，擅自改变捐赠财产的性质、用途的", "县级以上地方人民政府有关部门", "", .unmarked, "改正"⟩
theorem rule_98f9dab39c31_23 (e : Evidence) :
    review check_98f9dab39c31_23 e = .matched ↔ matched check_98f9dab39c31_23 e :=
  matched_iff check_98f9dab39c31_23 e
example : tests check_98f9dab39c31_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第八十二条（节选）　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由县级以上地方人民政府城乡规划主管部门责令停止建设；
责令事项核对
-/
def check_8797dac80494_82 : Rule := ⟨"未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "县级以上地方人民政府城乡规划主管部门", "", .unmarked, "停止建设"⟩
theorem rule_8797dac80494_82 (e : Evidence) :
    review check_8797dac80494_82 e = .matched ↔ matched check_8797dac80494_82 e :=
  matched_iff check_8797dac80494_82 e
example : tests check_8797dac80494_82 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第三十九条（节选）　未经批准或者未按批准的城市园林绿化规划设计进行施工的，由城市园林绿化行政主管部门责令停止施工，
责令事项核对
-/
def check_69c6da57150c_39 : Rule := ⟨"未经批准或者未按批准的城市园林绿化规划设计进行施工的", "城市园林绿化行政主管部门", "", .unmarked, "停止施工"⟩
theorem rule_69c6da57150c_39 (e : Evidence) :
    review check_69c6da57150c_39 e = .matched ↔ matched check_69c6da57150c_39 e :=
  matched_iff check_69c6da57150c_39 e
example : tests check_69c6da57150c_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第四十一条（节选）　未经批准改变城市园林绿化规划用地性质或者擅自占用城市园林绿地的，由城市园林绿化行政主管部门责令改正，
责令事项核对
-/
def check_69c6da57150c_41 : Rule := ⟨"未经批准改变城市园林绿化规划用地性质或者擅自占用城市园林绿地的", "城市园林绿化行政主管部门", "", .unmarked, "改正"⟩
theorem rule_69c6da57150c_41 (e : Evidence) :
    review check_69c6da57150c_41 e = .matched ↔ matched check_69c6da57150c_41 e :=
  matched_iff check_69c6da57150c_41 e
example : tests check_69c6da57150c_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第七十八条（节选）　违反本条例第五十五条第二款规定的，由县级以上地方人民政府确定的监督管理部门责令限期改正；
限期指令核对
-/
def check_f8489137bad8_78 : Rule := ⟨"违反本条例第五十五条第二款规定的", "县级以上地方人民政府确定的监督管理部门", "", .deadline, "改正"⟩
theorem rule_f8489137bad8_78 (e : Evidence) :
    review check_f8489137bad8_78 e = .matched ↔ matched check_f8489137bad8_78 e :=
  matched_iff check_f8489137bad8_78 e
example : tests check_f8489137bad8_78 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第七十三条（节选）　筹备设立的宗教活动场所违反本条例规定，在完成登记前开展宗教活动的，由县级以上地方人民政府宗教事务部门责令改正，
责令事项核对
-/
def check_41b71eea06fb_73 : Rule := ⟨"筹备设立的宗教活动场所违反本条例规定，在完成登记前开展宗教活动的", "县级以上地方人民政府宗教事务部门", "", .unmarked, "改正"⟩
theorem rule_41b71eea06fb_73 (e : Evidence) :
    review check_41b71eea06fb_73 e = .matched ↔ matched check_41b71eea06fb_73 e :=
  matched_iff check_41b71eea06fb_73 e
example : tests check_41b71eea06fb_73 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第三十八条（节选）　违反本条例第二十七条规定的，制作、播放有偿新闻的，由省或市、州人民政府广播电视行政部门责令改正，
责令事项核对
-/
def check_e334d9eded5e_38 : Rule := ⟨"违反本条例第二十七条规定的，制作、播放有偿新闻的", "省或市、州人民政府广播电视行政部门", "", .unmarked, "改正"⟩
theorem rule_e334d9eded5e_38 (e : Evidence) :
    review check_e334d9eded5e_38 e = .matched ↔ matched check_e334d9eded5e_38 e :=
  matched_iff check_e334d9eded5e_38 e
example : tests check_e334d9eded5e_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第五十八条（节选）　违反本条例第三十七条、第三十九条规定，擅自改变供水用途和供水计划的，由水行政主管部门责令改正，
责令事项核对
-/
def check_1ef748246169_58 : Rule := ⟨"违反本条例第三十七条、第三十九条规定，擅自改变供水用途和供水计划的", "水行政主管部门", "", .unmarked, "改正"⟩
theorem rule_1ef748246169_58 (e : Evidence) :
    review check_1ef748246169_58 e = .matched ↔ matched check_1ef748246169_58 e :=
  matched_iff check_1ef748246169_58 e
example : tests check_1ef748246169_58 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第三十九条（节选）　违反本条例第三十条规定，未按照规定对作业现场进行清理、平整的，由县级以上地方人民政府水行政主管部门责令限期整改；
限期指令核对
-/
def check_eed328498255_39 : Rule := ⟨"违反本条例第三十条规定，未按照规定对作业现场进行清理、平整的", "县级以上地方人民政府水行政主管部门", "", .deadline, "整改"⟩
theorem rule_eed328498255_39 (e : Evidence) :
    review check_eed328498255_39 e = .matched ↔ matched check_eed328498255_39 e :=
  matched_iff check_eed328498255_39 e
example : tests check_eed328498255_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第七十三条（节选）　违反本条例第四十九条第一款规定，未按规定建立单位专职消防队的，由消防救援部门责令限期改正；
限期指令核对
-/
def check_f0d06874fe7c_73 : Rule := ⟨"违反本条例第四十九条第一款规定，未按规定建立单位专职消防队的", "消防救援部门", "", .deadline, "改正"⟩
theorem rule_f0d06874fe7c_73 (e : Evidence) :
    review check_f0d06874fe7c_73 e = .matched ↔ matched check_f0d06874fe7c_73 e :=
  matched_iff check_f0d06874fe7c_73 e
example : tests check_f0d06874fe7c_73 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第三十七条（节选）　违反本条例第二十三条第三、七项规定的，由省电信管理机构责令改正，
责令事项核对
-/
def check_6a83c535926b_37 : Rule := ⟨"违反本条例第二十三条第三、七项规定的", "省电信管理机构", "", .unmarked, "改正"⟩
theorem rule_6a83c535926b_37 (e : Evidence) :
    review check_6a83c535926b_37 e = .matched ↔ matched check_6a83c535926b_37 e :=
  matched_iff check_6a83c535926b_37 e
example : tests check_6a83c535926b_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第三十八条（节选）　违反本条例第二十四条第一至三项规定的，由县级人民政府负责电信设施保护工作的行政主管部门责令改正；
责令事项核对
-/
def check_6a83c535926b_38 : Rule := ⟨"违反本条例第二十四条第一至三项规定的", "县级人民政府负责电信设施保护工作的行政主管部门", "", .unmarked, "改正"⟩
theorem rule_6a83c535926b_38 (e : Evidence) :
    review check_6a83c535926b_38 e = .matched ↔ matched check_6a83c535926b_38 e :=
  matched_iff check_6a83c535926b_38 e
example : tests check_6a83c535926b_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第四十七条（节选）　违反本条例第三十一条的规定，擅自移栽古树名木和天然原生珍贵树木的，由林业主管部门责令改正，
责令事项核对
-/
def check_1da57659e7a6_47 : Rule := ⟨"违反本条例第三十一条的规定，擅自移栽古树名木和天然原生珍贵树木的", "林业主管部门", "", .unmarked, "改正"⟩
theorem rule_1da57659e7a6_47 (e : Evidence) :
    review check_1da57659e7a6_47 e = .matched ↔ matched check_1da57659e7a6_47 e :=
  matched_iff check_1da57659e7a6_47 e
example : tests check_1da57659e7a6_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第四十八条（节选）　违反本条例第三十二条的规定，擅自移栽活立木的，由林业主管部门责令停止违法行为，
责令事项核对
-/
def check_1da57659e7a6_48 : Rule := ⟨"违反本条例第三十二条的规定，擅自移栽活立木的", "林业主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_1da57659e7a6_48 (e : Evidence) :
    review check_1da57659e7a6_48 e = .matched ↔ matched check_1da57659e7a6_48 e :=
  matched_iff check_1da57659e7a6_48 e
example : tests check_1da57659e7a6_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第四十条（节选）　违反本条例第十六条第一款规定，流动销售散装白酒的，由县级以上地方人民政府食品安全监督管理部门责令改正，
责令事项核对
-/
def check_c970b2b2d406_40 : Rule := ⟨"违反本条例第十六条第一款规定，流动销售散装白酒的", "县级以上地方人民政府食品安全监督管理部门", "", .unmarked, "改正"⟩
theorem rule_c970b2b2d406_40 (e : Evidence) :
    review check_c970b2b2d406_40 e = .matched ↔ matched check_c970b2b2d406_40 e :=
  matched_iff check_c970b2b2d406_40 e
example : tests check_c970b2b2d406_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文节选
第二十二条（节选）　违反本条例第八条第三款规定，在禁采区、禁采期和封育期内采集省重点保护野生植物的，由县级以上地方人民政府野生植物保护主管部门责令停止违法行为，
责令事项核对
-/
def check_8672e15a2269_22 : Rule := ⟨"违反本条例第八条第三款规定，在禁采区、禁采期和封育期内采集省重点保护野生植物的", "县级以上地方人民政府野生植物保护主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_8672e15a2269_22 (e : Evidence) :
    review check_8672e15a2269_22 e = .matched ↔ matched check_8672e15a2269_22 e :=
  matched_iff check_8672e15a2269_22 e
example : tests check_8672e15a2269_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第五十九条（节选）　违反本条例规定，公民、法人和其他组织在申报代表性项目保护单位或者传承人过程中弄虚作假的，由文化主管部门责令改正，
责令事项核对
-/
def check_250e377c926c_59 : Rule := ⟨"违反本条例规定，公民、法人和其他组织在申报代表性项目保护单位或者传承人过程中弄虚作假的", "文化主管部门", "", .unmarked, "改正"⟩
theorem rule_250e377c926c_59 (e : Evidence) :
    review check_250e377c926c_59 e = .matched ↔ matched check_250e377c926c_59 e :=
  matched_iff check_250e377c926c_59 e
example : tests check_250e377c926c_59 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第四十条（节选）　违反本条例第十九条第五项规定，在地表水饮用水水源一级保护区内水体清洗机动车辆的，由地方人民政府生态环境主管部门责令停止违法行为，
责令事项核对
-/
def check_9a7ad601dfb4_40 : Rule := ⟨"违反本条例第十九条第五项规定，在地表水饮用水水源一级保护区内水体清洗机动车辆的", "地方人民政府生态环境主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_9a7ad601dfb4_40 (e : Evidence) :
    review check_9a7ad601dfb4_40 e = .matched ↔ matched check_9a7ad601dfb4_40 e :=
  matched_iff check_9a7ad601dfb4_40 e
example : tests check_9a7ad601dfb4_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
