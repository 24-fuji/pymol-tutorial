![alt text](image.png)
↑手本
作業の概要，今回で言うとセクションの概要が該当．
日本語，英語の順で同じセルに書く

詳細な作業，習得する技能，知識など

上記の英語版


これらを添付した形の表にしてmd形式で以下に作成する．添付の画像はslackでの画像だが，このファイルからslackに反映するのはユーザーが担当

---

| 工程・Project | 作業項目 | Task |
| --- | --- | --- |
| 01. インストールと起動　Installation and Launching | Miniforge と conda で PyMOL をインストールする | Install PyMOL with Miniforge and conda |
| 01. インストールと起動　Installation and Launching | PyMOL を起動する (GUI / バッチモード / `-R` / Python) | Launch PyMOL (GUI / batch mode / `-R` / Python) |
| 01. インストールと起動　Installation and Launching | 動作確認とトラブルシューティング | Check that it works and troubleshoot |
| 02. 基本操作　Basic Operations | 画面構成とマウス操作を覚える | Learn the window layout and mouse controls |
| 02. 基本操作　Basic Operations | 構造を読み込む (ファイル / `fetch`) | Load structures (from a file / `fetch`) |
| 02. 基本操作　Basic Operations | タンパク質やリガンドの表示形式と色を変える | Change the representation and colors of proteins and ligands |
| 02. 基本操作　Basic Operations | 画像とセッションを保存する | Save images and sessions |
| 03. 演習: 図を作ってみる　Exercise: Making Figures | 課題 1: ヘモグロビン (4hhb) 全体の図を作る | Task 1: Make a figure of the whole hemoglobin (4hhb) |
| 03. 演習: 図を作ってみる　Exercise: Making Figures | 課題 2: ヘムの結合部位の拡大図を作る | Task 2: Make a close-up of the heme binding site |
| 04. コマンドとスクリプトの基本　Commands and Scripts Basics | コマンドラインとスクリプト (`.pml`) で操作する | Work with the command line and scripts (`.pml`) |
| 04. コマンドとスクリプトの基本　Commands and Scripts Basics | 選択の文法を使い、選択範囲に名前を付ける (`select`) | Use selection syntax and name selections (`select`) |
| 04. コマンドとスクリプトの基本　Commands and Scripts Basics | 表示と色を変える (`show` / `hide` / `color`) | Change representations and colors (`show` / `hide` / `color`) |
| 04. コマンドとスクリプトの基本　Commands and Scripts Basics | 視点とシーンを保存する (`get_view` / `scene`) | Save views and scenes (`get_view` / `scene`) |
| 04. コマンドとスクリプトの基本　Commands and Scripts Basics | 練習 Q1–Q3: 全体構造・イオン・残基の図を作る | Practice Q1–Q3: Make figures of the overall structure, ions and residues |
| 05. 選択の応用と距離の測定　Advanced Selection and Measuring Distances | 原子を選んで距離を測る (`distance`、水素結合) | Select atoms and measure distances (`distance`, hydrogen bonds) |
| 05. 選択の応用と距離の測定　Advanced Selection and Measuring Distances | 距離で選び、残基単位に広げる (`within` / `around` / `byres`) | Select by distance and expand to whole residues (`within` / `around` / `byres`) |
| 05. 選択の応用と距離の測定　Advanced Selection and Measuring Distances | 練習 Q4–Q5: 距離と基質の周りの残基の図を作る | Practice Q4–Q5: Make figures of a distance and the residues around the substrate |
| 06. 構造の重ね合わせ　Structural Alignment | 複数の構造を重ね合わせ、RMSD で比べる (`align` / `super`) | Superimpose multiple structures and compare them by RMSD (`align` / `super`) |
| 06. 構造の重ね合わせ　Structural Alignment | 練習 Q6: LeuT とドーパミン輸送体を重ねた図を作る | Practice Q6: Make a figure superimposing LeuT and the dopamine transporter |
| 07. 情報を色で表す　Representing Information with Color | グラデーションで B-factor などを色で表す (`spectrum`) | Represent B-factors and other values with a color gradient (`spectrum`) |
| 07. 情報を色で表す　Representing Information with Color | 表面を表示する (`surface` / `remove` / `create`) | Show the surface (`surface` / `remove` / `create`) |
| 07. 情報を色で表す　Representing Information with Color | 静電ポテンシャルを表面に表示する | Show the electrostatic potential on the surface |
| 07. 情報を色で表す　Representing Information with Color | 練習 Q7–Q8: B-factor と静電ポテンシャルの図を作る | Practice Q7–Q8: Make figures of B-factors and the electrostatic potential |
| 08. 最終課題: 論文 Fig 3A を再現する　Final Exercise: Reproducing Fig 3A of the Paper | テンプレートスクリプトを準備する | Prepare the template script |
| 08. 最終課題: 論文 Fig 3A を再現する　Final Exercise: Reproducing Fig 3A of the Paper | Q1–Q3: 全体構造・イオン・残基を表示する | Q1–Q3: Show the overall structure, ions and residues |
| 08. 最終課題: 論文 Fig 3A を再現する　Final Exercise: Reproducing Fig 3A of the Paper | Q4–Q5: 距離を測り、近くの残基を選ぶ | Q4–Q5: Measure a distance and select neighboring residues |
| 08. 最終課題: 論文 Fig 3A を再現する　Final Exercise: Reproducing Fig 3A of the Paper | Q6–Q8: 重ね合わせ・B-factor・静電ポテンシャルの図を作る | Q6–Q8: Make figures of the alignment, B-factors and electrostatic potential |
| 08. 最終課題: 論文 Fig 3A を再現する　Final Exercise: Reproducing Fig 3A of the Paper | 完成図・解答例と見比べて確認する | Check against the finished figures and the example answer |
| 09. 論文・スライド用の図を作る　Making Figures for Papers and Slides | 画像の大きさ・縦横比・画質を指定する (`png` / `viewport` / Ray) | Specify image size, aspect ratio and quality (`png` / `viewport` / ray) |
| 09. 論文・スライド用の図を作る　Making Figures for Papers and Slides | 背景と描き方を変える (透明な背景 / `ray_trace_mode`) | Change the background and ray tracing style (transparent background / `ray_trace_mode`) |
| 09. 論文・スライド用の図を作る　Making Figures for Papers and Slides | 見た目とラベルを整える (設定 / プリセット) | Polish the appearance and labels (settings / presets) |
| 09. 論文・スライド用の図を作る　Making Figures for Papers and Slides | 確認演習: HIV-1 プロテアーゼ (1hsg) で論文用の図を作る | Review exercise: Make a figure for a paper with HIV-1 protease (1hsg) |
| 10. Python で自動化する　Automating with Python | Python でコマンドを実行し、操作を記録する (`cmd` / `log_open`) | Run commands from Python and record operations (`cmd` / `log_open`) |
| 10. Python で自動化する　Automating with Python | 原子の情報を取り出して CSV に保存する (`cmd.iterate`) | Extract atom information and save it to CSV (`cmd.iterate`) |
| 10. Python で自動化する　Automating with Python | 複数の構造を一括で処理する | Process multiple structures at once |
| 10. Python で自動化する　Automating with Python | 構造ファイルを書き出し、オブジェクトを分ける (`save` / `create` / `extract`) | Export structure files and split objects (`save` / `create` / `extract`) |
| 10. Python で自動化する　Automating with Python | 確認演習: 3 つの LeuT 構造で Na⁺ の結合部位を一括で調べる | Review exercise: Examine the Na⁺ binding sites of three LeuT structures in bulk |
| 11. 動画を作る　Making Movies | 回転・首振りの動画を作る | Make rotating and rocking movies |
| 11. 動画を作る　Making Movies | シーンからシーンへ動く動画を作る | Make a movie that moves from scene to scene |
| 11. 動画を作る　Making Movies | MP4 と GIF に書き出す (ffmpeg / `movie.produce` / `mpng`) | Export to MP4 and GIF (ffmpeg / `movie.produce` / `mpng`) |
| 11. 動画を作る　Making Movies | 確認演習: 回転する動画を作る | Review exercise: Make a rotating movie |
| 付録: 名前の一覧と調べ方　Appendix: List of Names | 名前の組み立てと調べ方を理解する | Understand how names are built up and how to look them up |
| 付録: 名前の一覧と調べ方　Appendix: List of Names | アミノ酸の原子名、よく出る分子、使う構造を確認する | Review amino acid atom names, common molecules and the structures used |
